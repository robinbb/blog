# The tools that ./build, ./lint and ./check use, with what each is for
# and where to get it. ./prereqs reads this list; README.md describes the
# same tools.
#
# A tool published on npm needs no installation: when npx is on PATH, the
# tool runs through it, at the version given here, which npx keeps in
# npm's cache. Without npx, a copy on PATH is used. The versions are those
# the checks were tested with; update them deliberately.

module SiteCheck
  PREREQS = [
    { name: "hugo", used_by: "./build, ./lint",
      purpose: "builds the site",
      install: "https://gohugo.io/installation/" },
    { name: "nokogiri", gem: true, used_by: "./lint",
      purpose: "Ruby gem: parses HTML for the custom checks",
      install: "gem install nokogiri" },
    { name: "html-validate", npm: "html-validate@11.29.0",
      used_by: "./lint", purpose: "validates the HTML" },
    { name: "lychee", used_by: "./lint, ./check",
      purpose: "checks links: internal ones offline, external ones online",
      install: "https://github.com/lycheeverse/lychee#installation" },
    { name: "xmllint", used_by: "./lint",
      purpose: "checks that the feeds and the sitemap are well-formed",
      install: "part of libxml2: https://gitlab.gnome.org/GNOME/libxml2" },
    { name: "markdownlint-cli2", npm: "markdownlint-cli2@0.25.0",
      used_by: "./lint", purpose: "checks the formatting of the Markdown" },
    { name: "codespell", used_by: "./lint",
      purpose: "finds common misspellings",
      install: "pip install codespell (https://github.com/codespell-project/codespell)" },
    { name: "pa11y-ci", npm: "pa11y-ci@5.0.0", used_by: "./check --browser",
      purpose: "checks accessibility in a headless browser" },
    { name: "lighthouse", npm: "lighthouse@13.9.0",
      used_by: "./check --browser", purpose: "reports Lighthouse scores" },
    { name: "Chrome", chrome: true, used_by: "./check --browser",
      purpose: "the browser that pa11y-ci and Lighthouse drive",
      install: "Google Chrome or Chromium; set CHROME_PATH if it is " \
               "not found" },
  ].freeze

  def self.prereq(name)
    PREREQS.find { |p| p[:name] == name }
  end

  # The command that runs a tool: npx running the pinned npm package, else
  # the tool on PATH, else nil.
  def self.command(name)
    p = prereq(name)
    npx = which("npx") if p && p[:npm]
    return [npx, "--yes", p[:npm]] if npx
    path = which(name)
    path && [path]
  end

  # Returns how the prerequisite is met, or nil if it is not.
  def self.prereq_location(p)
    if p[:chrome]
      chrome
    elsif p[:gem]
      begin
        require p[:name]
        "Ruby gem"
      rescue LoadError
        nil
      end
    else
      cmd = command(p[:name])
      if cmd.nil? then nil
      elsif cmd.size == 1 then cmd[0]
      else "through npx, as #{p[:npm]}"
      end
    end
  end

  def self.prereq_present?(p)
    !prereq_location(p).nil?
  end
end
