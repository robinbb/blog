# The checks that ./check runs after ./lint. They need the network: they
# fetch the deployed site and follow the links to other sites.

require "json"
require "net/http"
require "securerandom"
require "tmpdir"
require "uri"
require_relative "sitecheck"
require_relative "site"

module SiteCheck
  module Check
    module_function

    USER_AGENT = "robinbb-site-check".freeze

    # Fetches an address without following redirects.
    def get(url)
      uri = URI(url)
      Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https",
                      open_timeout: 15, read_timeout: 30) do |http|
        http.get(uri.request_uri, "User-Agent" => USER_AGENT)
      end
    end

    # The address on the site at which Netlify serves a file in public/.
    def address(file)
      path = file.split("/").map { |s| URI.encode_www_form_component(s).gsub("+", "%20") }
                 .join("/")
      "/" + path.sub(%r{(\A|/)index\.html\z}, '\1')
    end

    # Compares every file in public/ (in the working tree) with what the
    # deployed site serves, byte for byte. Right after a push, Netlify
    # may still be deploying; run ./check again a minute later.
    def deployed(r)
      base = SiteCheck.base_url
      files = Dir.glob("**/*", File::FNM_DOTMATCH, base: PUBLIC)
                 .select { |f| File.file?(File.join(PUBLIC, f)) }
                 .reject { |f| f == "_redirects" }.sort
      queue = Queue.new
      files.each { |f| queue << f }
      results = Queue.new
      threads = Array.new(8) do
        Thread.new do
          uri = URI(base)
          Net::HTTP.start(uri.host, uri.port, use_ssl: true,
                          open_timeout: 15, read_timeout: 30) do |http|
            loop do
              f = begin
                    queue.pop(true)
                  rescue ThreadError
                    break
                  end
              begin
                res = http.get(address(f), "User-Agent" => USER_AGENT)
                same = res.code == "200" &&
                       res.body.to_s.b == File.binread(File.join(PUBLIC, f))
                results << [f, res.code, same]
              rescue StandardError => e
                results << [f, e.class.to_s, false]
              end
            end
          end
        end
      end
      threads.each(&:join)
      all = []
      all << results.pop until results.empty?
      all.sort.each do |f, code, same|
        next if same
        message = code == "200" ? "differs from the deployed file" :
          "the deployed site answers #{code}"
        r.error("public/#{f}", nil, "deployed", "#{address(f)}: #{message}")
      end
      r.say("#{all.size} files compared with #{base}")
    end

    # The patterns in tools/external-link-exclusions.txt: links to other
    # sites that ./check does not request.
    def excluded_links
      File.readlines(File.join(TOOLS, "external-link-exclusions.txt"))
          .map(&:strip).reject { |l| l.empty? || l.start_with?("#") }
    end

    # Checks every link to another site, with lychee. Links to the site
    # itself are covered by ./lint and by the deployment check; those in
    # tools/external-link-exclusions.txt are not requested.
    def external_links(r)
      host = Regexp.escape(URI(SiteCheck.base_url).host)
      Dir.mktmpdir("robinbb-check-") do |tmp|
        report = File.join(tmp, "report.json")
        out, status = r.run("lychee", "--root-dir", PUBLIC,
                            "--scheme", "https", "--scheme", "http",
                            "--exclude", "^https?://(www\.)?#{host}",
                            *excluded_links.flat_map { |re| ["--exclude", re] },
                            "--max-retries", "3", "--retry-wait-time", "5",
                            "--timeout", "20", "--host-concurrency", "2",
                            "--host-request-interval", "500ms",
                            "--max-concurrency", "16", "--user-agent",
                            USER_AGENT, "--extensions", "html",
                            "--no-progress", "--format", "json",
                            "--output", report, "public")
        unless File.exist?(report)
          r.say(out)
          r.error(nil, nil, "lychee", "no report (exit #{status.exitstatus})")
          next
        end
        data = JSON.parse(File.read(report))
        broken = Hash.new { |h, k| h[k] = [] }
        %w[error_map timeout_map].each do |map|
          (data[map] || {}).each do |file, links|
            links.each do |link|
              text = link.dig("status", "text").to_s
              broken[link["url"]] << [file, link.dig("span", "line"), text]
            end
          end
        end
        # A link that appears on many pages is reported once, at its
        # first page, with the number of pages.
        broken.sort.each do |url, places|
          file, line, = places.min_by { |p| [p[0], p[1].to_i] }
          text = places.map(&:last).reject { |t| t.include?("(cached)") }
                       .first || places.first.last
          more = places.size > 1 ? " (and #{places.size - 1} more places)" : ""
          r.error(file, line, "broken-link", "#{url}: #{text}#{more}")
        end
        r.say("#{data['total']} links, #{data['successful']} ok, " \
              "#{data['excludes']} excluded, #{data['errors']} broken, " \
              "#{data['timeouts']} timed out")
      end
    end

    # Requests each redirect and checks its status and target, then
    # checks the redirects to HTTPS and to the bare domain, and the 404
    # page.
    def live_redirects(r)
      base = SiteCheck.base_url
      host = URI(base).host
      expect = lambda do |file, line, url, status, target|
        res = get(url)
        location = res["location"] && URI.join(url, res["location"]).to_s
        target = URI.join(base + "/", target).to_s
        if res.code != status.to_s || location != target
          r.error(file, line, "live-redirect",
                  "#{url}: #{res.code} -> #{location.inspect}, expected " \
                  "#{status} -> #{target}")
        else
          r.say("ok  #{url} -> #{res.code} #{location}")
        end
      end

      SiteCheck.redirects.each do |rd|
        instances = SiteCheck.redirect_instances(rd)
        if instances.empty?
          r.warning(rd.file, rd.line, "live-redirect",
                    "#{rd.from}: no address on which to test it")
        end
        instances.each do |from, to|
          expect.call(rd.file, rd.line, base + from, rd.status, to)
        end
      end
      # The other forms of the site's address must lead, by permanent
      # redirects, to the site. Netlify takes http://www. first to
      # https://www., so a chain of redirects is allowed.
      ["http://#{host}/", "https://www.#{host}/",
       "http://www.#{host}/"].each do |start|
        url = start
        hops = []
        4.times do
          res = get(url)
          break unless res.code =~ /\A30\d\z/ && res["location"]
          hops << res.code
          url = URI.join(url, res["location"]).to_s
          break if url == "#{base}/"
        end
        if url == "#{base}/" && hops.all? { |c| c == "301" }
          r.say("ok  #{start} -> #{hops.join(' -> ')} #{url}")
        else
          r.error(nil, nil, "live-redirect",
                  "#{start}: ends at #{url} after #{hops.join(', ')}; " \
                  "expected 301s to #{base}/")
        end
      end

      missing = "#{base}/no-such-page-#{SecureRandom.hex(4)}/"
      res = get(missing)
      page = File.binread(File.join(PUBLIC, "404.html"))
      if res.code != "404"
        r.error("public/404.html", nil, "not-found",
                "#{missing}: #{res.code}, expected 404")
      elsif res.body.to_s.b != page
        r.error("public/404.html", nil, "not-found",
                "#{missing}: 404, but not with public/404.html")
      else
        r.say("ok  #{missing} -> 404 with public/404.html")
      end
    end

    # The pages that the browser checks visit: those in the sitemap.
    def sitemap_urls
      xml = File.read(File.join(PUBLIC, "sitemap.xml"))
      xml.scan(%r{<loc>([^<]+)</loc>}).flatten
    end

    # Accessibility, with pa11y-ci (axe and HTML_CodeSniffer), in a
    # headless browser, over every page in the deployed sitemap.
    def pa11y(r)
      Dir.mktmpdir("robinbb-check-") do |tmp|
        report = File.join(tmp, "report.json")
        config = File.join(tmp, "pa11y.json")
        errors = File.join(tmp, "errors.txt")
        File.write(config, JSON.generate(
          "defaults" => {
            "runners" => %w[axe htmlcs], "timeout" => 60_000,
            "chromeLaunchConfig" => { "executablePath" => SiteCheck.chrome }
          },
          "urls" => sitemap_urls
        ))
        pa11y = SiteCheck.command("pa11y-ci")
        puts "  $ #{pa11y.join(" ")} --config #{config} --json > #{report}"
        # The report goes to a file: Node cuts off long output to a pipe.
        # The browser is the one found on this machine, so puppeteer
        # need not download its own.
        system({ "PUPPETEER_SKIP_DOWNLOAD" => "true" },
               *pa11y, "--config", config, "--json",
               out: report, err: errors, chdir: ROOT)
        data = begin
                 JSON.parse(File.read(report))
               rescue StandardError
                 r.say(File.read(errors).lines.first(5).join)
                 r.error(nil, nil, "pa11y", "pa11y-ci produced no report")
                 next
               end
        base = SiteCheck.base_url
        (data["results"] || {}).each do |url, issues|
          file = "public" + url.sub(base, "")
          file += "index.html" if file.end_with?("/")
          Array(issues).each do |i|
            next unless i.is_a?(Hash)
            args = [file, nil, i["code"].to_s,
                    "#{i['message']} (#{i['selector']})"]
            i["type"] == "error" ? r.error(*args) : r.warning(*args)
          end
        end
        r.say("#{data['total']} pages, #{data['passes']} passed, " \
              "#{data['errors']} errors")
      end
    end

    # Lighthouse's scores for a few representative pages. It only
    # reports: the scores vary from run to run.
    def lighthouse(r)
      base = SiteCheck.base_url
      feed = File.read(File.join(PUBLIC, "blog", "index.xml"))
      newest = feed[%r{<item>.*?<link>([^<]+)</link>}m, 1]
      urls = ["#{base}/", "#{base}/blog/", newest, "#{base}/daily/",
              "#{base}/contact/"].compact
      Dir.mktmpdir("robinbb-check-") do |tmp|
        urls.each_with_index do |url, n|
          report = File.join(tmp, "#{n}.json")
          _, status = r.run("lighthouse", url, "--output=json",
                            "--output-path=#{report}", "--quiet",
                            "--chrome-flags=--headless=new",
                            env: { "CHROME_PATH" => SiteCheck.chrome })
          unless status.success? && File.exist?(report)
            r.warning(nil, nil, "lighthouse", "#{url}: Lighthouse failed")
            next
          end
          data = JSON.parse(File.read(report))
          scores = data["categories"].values.map do |c|
            "#{c['title']} #{(c['score'].to_f * 100).round}"
          end
          r.say("#{url}: #{scores.join(', ')}")
          data["audits"].values.select do |a|
            a["score"] && a["score"] < 0.9 &&
              %w[binary numeric].include?(a["scoreDisplayMode"])
          end.sort_by { |a| a["score"] }.first(5).each do |a|
            r.say("    #{(a['score'] * 100).round}  #{a['title']}")
          end
        end
      end
    end
  end
end
