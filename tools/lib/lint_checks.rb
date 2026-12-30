# The checks that ./lint runs. None of them needs the network. Each
# takes a SiteCheck::Reporter and reports what it finds.

require "date"
require "fileutils"
require "json"
require "tmpdir"
require_relative "sitecheck"
require_relative "site"

module SiteCheck
  module Lint
    module_function

    # Builds the site into a temporary directory and compares the result
    # with public/. Netlify publishes public/ as committed, so a source
    # change without ./build would otherwise go out stale. Hugo's
    # warnings, such as unused templates, are reported too. Two pages with
    # the same path are an error: one would silently overwrite the other.
    def build(r)
      Dir.mktmpdir("robinbb-lint-") do |tmp|
        out, status = r.run("hugo", "--source", "hugo", "--destination", tmp,
                            "--printPathWarnings", "--printUnusedTemplates",
                            "--logLevel", "warn",
                            env: { "HUGO_ENV" => "production" })
        out.each_line do |l|
          next unless l =~ /^(WARN|ERROR)\s+(.*)$/
          level, text = $1, $2
          source = text[/source "([^"]+)"/, 1]
          text = text.sub(/,? source "[^"]+"/, "")
          if text.start_with?("Duplicate target paths")
            r.error(source, nil, "duplicate-path", text)
          elsif level == "ERROR"
            r.error(source, nil, "hugo", text)
          else
            r.warning(source, nil, "hugo", text)
          end
        end
        unless status.success?
          r.say(out)
          r.error(nil, nil, "hugo", "Hugo failed (exit #{status.exitstatus})")
          next
        end

        built = Dir.glob("**/*", File::FNM_DOTMATCH, base: tmp)
                   .select { |f| File.file?(File.join(tmp, f)) }.sort
        committed = Dir.glob("**/*", File::FNM_DOTMATCH, base: PUBLIC)
                       .select { |f| File.file?(File.join(PUBLIC, f)) }.sort
        (built - committed).each do |f|
          r.error("public/#{f}", nil, "stale-public",
                  "missing from public/: run ./build")
        end
        (committed - built).each do |f|
          r.error("public/#{f}", nil, "stale-public",
                  "not produced by the build: run ./build")
        end
        (built & committed).each do |f|
          next if FileUtils.identical?(File.join(tmp, f), File.join(PUBLIC, f))
          r.error("public/#{f}", nil, "stale-public",
                  "differs from a fresh build: run ./build")
        end
        r.say("#{built.size} files built, #{committed.size} in public/")
      end
    end

    # Validates the HTML with html-validate (tools/html-validate.json).
    def html_validate(r)
      Dir.mktmpdir("robinbb-lint-") do |tmp|
        # The report goes to a file: Node cuts off long output to a pipe.
        report = File.join(tmp, "report.json")
        files = SiteCheck.html_files
        out, status = r.run("html-validate", "--config",
                            "tools/html-validate.json", "--formatter",
                            "json=#{report}", *files)
        unless File.exist?(report)
          r.say(out)
          r.error(nil, nil, "html-validate",
                  "no report (exit #{status.exitstatus})")
          next
        end
        JSON.parse(File.read(report)).each do |result|
          result["messages"].each do |m|
            args = [result["filePath"], m["line"], m["ruleId"], m["message"]]
            m["severity"] == 2 ? r.error(*args) : r.warning(*args)
          end
        end
        r.say("#{files.size} pages validated")
      end
    end

    # Checks every link within the site, including fragments, offline:
    # each must lead to a file in public/. The slide decks are included.
    def links(r)
      Dir.mktmpdir("robinbb-lint-") do |tmp|
        report = File.join(tmp, "report.json")
        out, status = r.run("lychee", "--offline", "--root-dir", PUBLIC,
                            "--include-fragments", "--extensions", "html",
                            "--no-progress", "--format", "json",
                            "--output", report, "public")
        unless File.exist?(report)
          r.say(out)
          r.error(nil, nil, "lychee", "no report (exit #{status.exitstatus})")
          next
        end
        data = JSON.parse(File.read(report))
        %w[error_map timeout_map].each do |map|
          (data[map] || {}).each do |file, links|
            links.each do |link|
              url = link["url"].sub("file://#{ROOT}/", "")
              r.error(file, link.dig("span", "line"), "broken-link",
                      "#{url}: #{link.dig('status', 'text')}")
            end
          end
        end
        r.say("#{data['total']} links, #{data['successful']} ok, " \
              "#{data['excludes']} external (checked by ./check), " \
              "#{data['errors']} broken")
      end
    end

    # Checks that the feeds and the sitemap are well-formed XML.
    def xml(r)
      files = Dir.glob("public/**/*.xml", base: ROOT).sort
      out, status = r.run("xmllint", "--noout", *files)
      out.each_line do |l|
        next unless l =~ /^(\S+?):(\d+): (.*)$/
        r.error($1, $2.to_i, "xml", $3)
      end
      if !status.success? && out !~ /^\S+?:\d+: /
        r.say(out)
        r.error(nil, nil, "xml", "xmllint failed (exit #{status.exitstatus})")
      end
      r.say("#{files.size} XML files checked")
    end

    # Structural rules that html-validate does not cover.
    def structure(r)
      require "nokogiri"
      files = SiteCheck.html_files
      files.each do |f|
        d = Nokogiri::HTML5(File.read(File.join(ROOT, f)))
        r.error(f, nil, "lang", "<html> has no lang") unless d.at("html")["lang"]
        n = d.css("main").size
        r.error(f, nil, "one-main", "#{n} <main> elements") unless n == 1
        n = d.css("h1").size
        r.error(f, nil, "one-h1", "#{n} <h1> elements") unless n == 1
        d.css("time:not([datetime])").each do |t|
          r.error(f, t.line, "time-datetime", "<time> has no datetime")
        end
        d.css("div, span, p, li, section, article").each do |e|
          next unless e.children.all? { |c| c.text? && c.text.strip.empty? }
          next if e["aria-hidden"]
          # Hugo marks up a blank line of highlighted code as a <span> that
          # holds only the line break.
          next if e.name == "span" && e.at_xpath("ancestor::pre")
          r.error(f, e.line, "empty-element", "empty <#{e.name}>")
        end
        d.css("section, article").each do |e|
          next if e.at("h1, h2, h3, h4, h5, h6")
          r.error(f, e.line, "sectioning-heading", "<#{e.name}> has no heading")
        end
        d.css("a[target=_blank]").each do |a|
          next if a["rel"].to_s.split.include?("noopener")
          r.error(f, a.line, "blank-target",
                  "target=_blank without rel=noopener")
        end
      end
      r.say("#{files.size} pages checked")
    end

    # Titles, descriptions, canonical addresses, robots tags, the sitemap
    # and the structured data (JSON-LD).
    def seo(r)
      require "nokogiri"
      base = SiteCheck.base_url
      sitemap = Nokogiri::XML(File.read(File.join(PUBLIC, "sitemap.xml")))
      in_sitemap = sitemap.xpath("//*[local-name()='loc']").map do |loc|
        loc.text.sub(base, "")
      end
      titles = Hash.new { |h, k| h[k] = [] }
      descriptions = Hash.new { |h, k| h[k] = [] }
      defined_ids = {}
      referenced_ids = []

      SiteCheck.html_files.each do |f|
        d = Nokogiri::HTML5(File.read(File.join(ROOT, f)))
        url = "/" + f.sub("public/", "").sub(/index\.html\z/, "")
        robots = d.at('meta[name="robots"]')&.[]("content").to_s
        # Search engines show the title and description only of pages
        # they index. The 404 page is served with status 404, which is
        # never indexed. The later pages of a paginated list repeat the
        # first page's description, and are left out of the sitemap.
        indexed = !robots.include?("noindex") && url != "/404.html"
        paginated = url =~ %r{/page/\d+/\z}
        judged = indexed && !paginated

        title = d.at("title")&.text.to_s.strip
        if title.empty?
          r.error(f, nil, "title", "no <title>")
        elsif judged && title.size > 60
          r.warning(f, nil, "title-length",
                    "title is #{title.size} characters (over 60): #{title}")
        end
        desc = d.at('meta[name="description"]')&.[]("content").to_s.strip
        if indexed && desc.empty?
          r.error(f, nil, "description", "no description <meta>")
        elsif judged && (desc.size < 70 || desc.size > 155)
          r.warning(f, nil, "description-length",
                    "description is #{desc.size} characters (not 70-155)")
        end
        if judged
          titles[title] << f unless title.empty?
          descriptions[desc] << f unless desc.empty?
        end

        canonical = d.at('link[rel="canonical"]')&.[]("href")
        if url != "/404.html" && canonical != base + url
          r.error(f, nil, "canonical",
                  "canonical is #{canonical.inspect}, not #{base + url}")
        end

        if url.start_with?("/tags/") && url != "/tags/" &&
           robots != "noindex, follow"
          r.error(f, nil, "robots",
                  "tag page has robots #{robots.inspect}, not \"noindex, follow\"")
        end
        if in_sitemap.include?(url) && !indexed
          r.error(f, nil, "sitemap", "in the sitemap but marked noindex")
        elsif judged && !in_sitemap.include?(url)
          r.warning(f, nil, "sitemap", "indexable but not in the sitemap")
        end

        d.css('script[type="application/ld+json"]').each do |s|
          begin
            data = JSON.parse(s.text)
          rescue JSON::ParserError => e
            r.error(f, s.line, "json-ld", "does not parse: #{e.message[0, 80]}")
            next
          end
          walk = lambda do |node|
            case node
            when Hash
              if node["@id"] && node.size == 1
                referenced_ids << [node["@id"], f]
              elsif node["@id"]
                defined_ids[node["@id"]] = f
              end
              node.each_value { |v| walk.call(v) }
            when Array
              node.each { |v| walk.call(v) }
            end
          end
          walk.call(data)
        end
      end

      referenced_ids.uniq.each do |id, f|
        next if defined_ids.key?(id)
        r.error(f, nil, "json-ld", "@id #{id} is defined on no page")
      end
      { "title" => titles, "description" => descriptions }.each do |what, map|
        map.each do |text, files|
          next if files.size < 2
          r.warning(files.first, nil, "duplicate-#{what}",
                    "same #{what} on #{files.size} pages: " \
                    "#{files.join(', ')}")
        end
      end
      in_sitemap.each do |url|
        next if SiteCheck.public_file(url)
        r.error("public/sitemap.xml", nil, "sitemap", "#{url} has no page")
      end
    end

    # The redirects in public/_redirects and netlify.toml: each target
    # must exist, and no source may be a file in public/, which Netlify
    # would serve instead of redirecting. A rule with a placeholder
    # (:name) or a splat (*) matches many addresses; ./check tests it.
    def redirects(r)
      list = SiteCheck.redirects
      list.each do |rd|
        if rd.from.nil? || rd.to.nil?
          r.error(rd.file, rd.line, "redirect", "no from or no to")
          next
        end
        if SiteCheck.pattern?(rd.from)
          r.say("#{rd.file}:#{rd.line}: #{rd.from} -> #{rd.to}: a pattern; " \
                "tested by ./check")
          next
        end
        if rd.to.start_with?("/") && !SiteCheck.public_file(rd.to)
          r.error(rd.file, rd.line, "redirect-target",
                  "#{rd.from} -> #{rd.to}: target has no page")
        end
        if !rd.force && SiteCheck.public_file(rd.from)
          r.error(rd.file, rd.line, "redirect-shadowed",
                  "#{rd.from} is a file in public/, served instead of the " \
                  "redirect")
        end
      end
      r.say("#{list.size} redirects checked")
    end

    # The RSS feeds: every item's link must have a page, and a full-text
    # item (content:encoded) must contain no relative links, which an
    # email would not resolve.
    def feeds(r)
      require "nokogiri"
      base = SiteCheck.base_url
      feeds = Dir.glob("public/**/*.xml", base: ROOT).sort.select do |f|
        File.read(File.join(ROOT, f), 512).include?("<rss")
      end
      feeds.each do |f|
        x = Nokogiri::XML(File.read(File.join(ROOT, f)))
        items = x.xpath("//item")
        items.each do |item|
          link = item.at_xpath("link")&.text.to_s
          unless link.start_with?(base + "/") &&
                 SiteCheck.public_file(link.sub(base, ""))
            r.error(f, item.line, "feed-link", "item link #{link} has no page")
          end
          encoded = item.xpath("*[local-name()='encoded']").first
          next unless encoded
          Nokogiri::HTML5.fragment(encoded.text).css("[href], [src]").each do |e|
            value = e["href"] || e["src"]
            next if value =~ /\A(https?:|mailto:|#|data:)/
            r.error(f, item.line, "feed-relative-link",
                    "#{link}: relative link #{value}")
          end
        end
        r.say("#{f}: #{items.size} items")
      end
    end

    # Generated HTML must have no blank or whitespace-only lines and no
    # trailing whitespace outside <pre>: AGENTS.md's template rules.
    def whitespace(r)
      SiteCheck.html_files.each do |f|
        in_pre = false
        File.readlines(File.join(ROOT, f)).each_with_index do |line, i|
          was_in_pre = in_pre
          line.scan(%r{<(/?)pre[\s>]}i) { |close| in_pre = close.first.empty? }
          next if was_in_pre
          text = line.chomp
          if text.strip.empty?
            r.error(f, i + 1, "blank-line", "blank or whitespace-only line")
          elsif text =~ /[ \t]\z/ && !in_pre
            r.error(f, i + 1, "trailing-whitespace", "trailing whitespace")
          end
        end
      end
    end

    # The front matter of every content file, by path. Yields the path of
    # each file whose front matter cannot be read, with the problem.
    def content_matter
      matter = {}
      Dir.glob("hugo/content/**/*.md", base: ROOT).sort.each do |f|
        yaml = File.read(File.join(ROOT, f))[/\A---\n(.*?)^---\n/m, 1]
        if yaml.nil?
          yield f, "no YAML front matter" if block_given?
          next
        end
        begin
          matter[f] = YAML.safe_load(yaml, permitted_classes: [Date, Time]) || {}
        rescue Psych::Exception => e
          yield f, e.message if block_given?
        end
      end
      matter
    end

    # The content files that are drafts. A page is a draft if it or any
    # section above it is one.
    def drafts(matter = content_matter)
      matter.keys.select do |f|
        dirs = File.dirname(f).split("/")
        sections = (1..dirs.size).map { |n| File.join(*dirs.first(n), "_index.md") }
        [f, *sections].any? { |p| matter.dig(p, "draft") == true }
      end
    end

    # AGENTS.md's rules for front matter, on every page that is not a
    # draft: a description; alt text for a featured image; and an update
    # note with a lastmod.
    def front_matter(r)
      unreadable = 0
      matter = content_matter do |path, problem|
        unreadable += 1
        r.error(path, 1, "front-matter", problem)
      end
      skipped = drafts(matter)
      matter.each do |path, fm|
        next if skipped.include?(path)
        if fm["description"].to_s.strip.empty?
          r.error(path, 1, "description", "no description")
        end
        if !fm["featured_image"].to_s.strip.empty? &&
           fm["featured_image_alt"].to_s.strip.empty?
          r.error(path, 1, "featured-image-alt",
                  "featured_image without featured_image_alt")
        end
        if fm["lastmod"] && fm["update_note"].to_s.strip.empty?
          r.error(path, 1, "update-note", "lastmod without update_note")
        elsif fm["update_note"] && !fm["lastmod"]
          r.error(path, 1, "update-note", "update_note without lastmod")
        end
      end
      r.say("#{matter.size + unreadable} content files, " \
            "#{skipped.size} of them drafts, which are not checked")
    end

    # Formatting of the Markdown (tools/markdownlint.jsonc): the
    # repository's documents, and all content but drafts.
    def markdown(r)
      skipped = drafts
      out, status = r.run("markdownlint-cli2", "--config",
                          "tools/markdownlint.jsonc", "*.md",
                          "hugo/content/**/*.md",
                          *skipped.map { |f| "##{f}" })
      found = 0
      out.each_line do |l|
        next unless l =~ %r{^(\S+?):(\d+)(?::\d+)?\s+(?:error\s+|warning\s+)?(MD\d+/[\w-]+)\s+(.*)$}
        found += 1
        r.error($1, $2.to_i, $3, $4)
      end
      if !status.success? && found.zero?
        r.say(out)
        r.error(nil, nil, "markdownlint",
                "markdownlint-cli2 failed (exit #{status.exitstatus})")
      end
      r.say(out.lines.grep(/^Linting:/).first.to_s.strip)
      r.say("#{skipped.size} drafts not checked")
    end

    # Common misspellings, in the content, the templates and the
    # repository's own files, but not in drafts. Words in addresses are
    # ignored.
    def spelling(r)
      skipped = drafts
      paths = %w[README.md AGENTS.md TODO.md CHANGELOG.md netlify.toml
                 build watch prereqs lint check .githooks tools
                 hugo/config.toml hugo/content hugo/layouts]
      out, status = r.run("codespell", "--uri-ignore-words-list", "*",
                          "--skip", ["*.svg", *skipped].join(","), *paths)
      found = 0
      out.each_line do |l|
        next unless l =~ /^(\S+?):(\d+): (\S+) ==> (.*)$/
        found += 1
        r.error($1, $2.to_i, $3.downcase, "#{$3} ==> #{$4.strip}")
      end
      if !status.success? && found.zero?
        r.say(out)
        r.error(nil, nil, "codespell",
                "codespell failed (exit #{status.exitstatus})")
      end
      r.say("#{skipped.size} drafts not checked")
    end
  end
end
