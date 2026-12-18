# Facts about the site that both ./lint and ./check need: its address,
# its redirects, and how an address maps to a file in public/.

require_relative "sitecheck"

module SiteCheck
  # The site's address, without the trailing slash, from baseURL in
  # hugo/config.toml.
  def self.base_url
    @base_url ||= begin
      config = File.read(File.join(ROOT, "hugo", "config.toml"))
      config[/^baseURL\s*=\s*"([^"]+)"/, 1].to_s.chomp("/")
    end
  end

  # The file in public/ that Netlify serves for an address on the site
  # (a path such as "/blog/" or "/blog/index.xml"), or nil if there is
  # none.
  def self.public_file(path)
    path = path.sub(/[?#].*/, "")
    path = path.split("/").map { |s| s.gsub(/%([0-9A-Fa-f]{2})/) { $1.hex.chr } }
               .join("/") + (path.end_with?("/") ? "/" : "")
    candidates = if path.end_with?("/")
                   [File.join(PUBLIC, path, "index.html")]
                 else
                   [File.join(PUBLIC, path), File.join(PUBLIC, path, "index.html")]
                 end
    candidates.find { |f| File.file?(f) }
  end

  Redirect = Struct.new(:from, :to, :status, :force, :file, :line)

  # True if a redirect's source is a pattern: it has a placeholder
  # (:name) or a splat (*).
  def self.pattern?(from)
    from.include?("*") || from.split("/").any? { |s| s.start_with?(":") }
  end

  # The concrete addresses on which to test a redirect: the redirect
  # itself, or, for a pattern, one instance per top-level directory of
  # public/ for which the target has a page. Returns [from, to] pairs.
  def self.redirect_instances(rd)
    return [[rd.from, rd.to]] unless pattern?(rd.from)
    names = rd.from.scan(/:(\w+)/).flatten.uniq
    return [] unless names.size == 1 && !rd.from.include?("*")
    Dir.children(PUBLIC).sort.map do |dir|
      next unless File.directory?(File.join(PUBLIC, dir))
      from = rd.from.gsub(":#{names[0]}", dir)
      to = rd.to.gsub(":#{names[0]}", dir)
      public_file(to) ? [from, to] : nil
    end.compact
  end

  # The redirects that Netlify serves: those that Hugo generates in
  # public/_redirects, then those written by hand in netlify.toml.
  def self.redirects
    list = []
    file = File.join(PUBLIC, "_redirects")
    if File.exist?(file)
      File.readlines(file).each_with_index do |l, i|
        next if l.strip.empty? || l.strip.start_with?("#")
        from, to, status = l.split
        list << Redirect.new(from, to, status.to_s.delete("!").to_i,
                             status.to_s.end_with?("!"), "public/_redirects",
                             i + 1)
      end
    end
    toml = File.join(ROOT, "netlify.toml")
    current = nil
    File.readlines(toml).each_with_index do |l, i|
      if l.strip == "[[redirects]]"
        current = Redirect.new(nil, nil, 301, false, "netlify.toml", i + 1)
        list << current
      elsif l =~ /^\s*\[/
        current = nil
      elsif current && l =~ /^\s*(from|to|status|force)\s*=\s*"?([^"\s]+)"?/
        key, value = $1, $2
        case key
        when "from" then current.from = value
        when "to" then current.to = value
        when "status" then current.status = value.to_i
        when "force" then current.force = value == "true"
        end
      end
    end
    list
  end
end
