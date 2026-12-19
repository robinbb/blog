# The framework shared by ./lint and ./check: it runs named checks,
# collects their findings, filters them through tools/accepted.yml and
# prints them, with a summary at the end.
#
# The scripts must run on Ruby 2.6, which some systems still ship, so this
# code avoids newer methods such as Array#tally and Enumerable#filter_map.

require "open3"
require "yaml"
require_relative "prereqs"

module SiteCheck
  ROOT = File.expand_path("../..", __dir__)
  PUBLIC = File.join(ROOT, "public")
  TOOLS = File.join(ROOT, "tools")

  # One problem reported by a check. The path is relative to the
  # repository's root; the line may be nil.
  Finding = Struct.new(:check, :severity, :path, :line, :rule, :message,
                       :accepted) do
    def to_s
      where = [path, line].compact.join(":")
      tag = accepted ? "accepted" : severity.to_s
      [where, tag, rule, message].reject(&:empty?).join(": ")
    end
  end

  # Returns the full path of an executable found on PATH, or nil.
  def self.which(name)
    ENV.fetch("PATH", "").split(File::PATH_SEPARATOR).each do |dir|
      path = File.join(dir, name)
      return path if File.file?(path) && File.executable?(path)
    end
    nil
  end

  # The Chrome or Chromium that the browser checks use: $CHROME_PATH,
  # else the first found by its usual names on PATH or in the usual
  # places on macOS and Windows. Returns nil if there is none.
  def self.chrome
    return ENV["CHROME_PATH"] if ENV["CHROME_PATH"].to_s != ""
    %w[google-chrome google-chrome-stable chromium chromium-browser chrome]
      .each { |name| path = which(name) and return path }
    [
      "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
      "/Applications/Chromium.app/Contents/MacOS/Chromium",
      "C:/Program Files/Google/Chrome/Application/chrome.exe",
      "C:/Program Files (x86)/Google/Chrome/Application/chrome.exe",
    ].find { |path| File.executable?(path) }
  end

  # Returns a path relative to the repository's root.
  def self.relative(path)
    path = path.to_s
    path.start_with?(ROOT + "/") ? path[(ROOT.size + 1)..-1] : path
  end

  # The HTML files in public/, relative to the repository's root. The
  # slide decks are hand-written and use the Slidy framework; only their
  # links are checked, so most checks leave them out.
  def self.html_files(slides: false)
    files = Dir.glob("public/**/*.html", base: ROOT).sort
    slides ? files : files.reject { |f| f.start_with?("public/slides/") }
  end

  # The findings that have been looked at and accepted, each with the
  # reason, from tools/accepted.yml.
  class Accepted
    FILE = File.join(TOOLS, "accepted.yml")

    def initialize
      @entries = (YAML.load_file(FILE) || []).each_with_index.map do |e, i|
        %w[check rule reason].each do |key|
          next if e[key].to_s.strip != ""
          abort "#{FILE}: entry #{i + 1} has no #{key}"
        end
        e.merge("used" => false)
      end
    end

    # Returns the entry that accepts the finding, or nil. An entry
    # matches when its check and rule are the finding's, its path (a
    # glob, if given) matches the finding's path, and its match (a
    # string, or a list of strings, if given) occurs in the finding's
    # message.
    def match(finding)
      entry = @entries.find do |e|
        e["check"] == finding.check && e["rule"] == finding.rule &&
          (e["path"].nil? ||
           File.fnmatch?(e["path"], finding.path.to_s,
                         File::FNM_PATHNAME | File::FNM_EXTGLOB)) &&
          Array(e["match"]).all? { |m| finding.message.include?(m) }
      end
      entry["used"] = true if entry
      entry
    end

    # The entries for the given checks that matched nothing: either the
    # problem was fixed, or the entry is wrong.
    def unused(checks)
      @entries.select { |e| !e["used"] && checks.include?(e["check"]) }
    end
  end

  # What a check uses to report: findings, and lines of output.
  class Reporter
    attr_reader :findings, :skipped

    def initialize(check, accepted)
      @check = check
      @accepted = accepted
      @findings = []
      @skipped = nil
    end

    def error(path, line, rule, message)
      add(:error, path, line, rule, message)
    end

    def warning(path, line, rule, message)
      add(:warning, path, line, rule, message)
    end

    # Prints a line of the tool's output, or a note from the check.
    def say(text)
      text.to_s.each_line { |l| puts "  #{l.chomp}" }
    end

    # Marks the check as not run, with the reason.
    def skip(reason)
      @skipped = reason
    end

    # Runs a command from the repository's root and returns its output
    # (stdout and stderr together) and status. A tool published on npm
    # runs through npx, if there is one (see prereqs.rb). The command is
    # printed first, so that it can be rerun by hand.
    def run(*cmd, env: {})
      cmd = (SiteCheck.command(cmd[0]) || [cmd[0]]) + cmd[1..-1]
      shown = cmd.map { |a| a =~ /[\s"'*?]/ ? a.inspect : a }
      shown = shown.first(8) + ["... (#{cmd.size - 8} more)"] if cmd.size > 10
      puts "  $ #{shown.join(' ')}"
      Open3.capture2e(env, *cmd, chdir: ROOT)
    end

    private

    def add(severity, path, line, rule, message)
      f = Finding.new(@check, severity, SiteCheck.relative(path), line, rule,
                      message.to_s.strip)
      entry = @accepted.match(f)
      f.accepted = entry && entry["reason"]
      @findings << f
      puts "  #{f}"
      puts "      (#{f.accepted.strip.gsub(/\s+/, ' ')})" if f.accepted
    end
  end

  # Runs checks one after another and prints a summary.
  class Runner
    Result = Struct.new(:name, :findings, :skipped, :seconds)

    # The most findings of one check that the end of the run repeats.
    REPEATED = 10

    def initialize(title)
      @title = title
      @accepted = Accepted.new
      @results = []
    end

    # Runs a check. If any of the tools it needs is not installed, it is
    # skipped with a warning rather than failed: ./prereqs lists them. A
    # tool named "gem:x" is the Ruby gem x; any other is a command.
    def check(name, needs: [])
      puts "", "== #{name} =="
      reporter = Reporter.new(name, @accepted)
      started = Process.clock_gettime(Process::CLOCK_MONOTONIC)
      missing = needs.reject do |tool|
        if tool.start_with?("gem:")
          begin
            require tool.sub("gem:", "")
            true
          rescue LoadError
            false
          end
        elsif tool == "chrome"
          SiteCheck.chrome
        else
          SiteCheck.command(tool)
        end
      end
      if missing.empty?
        begin
          yield reporter
        rescue StandardError => e
          reporter.error(nil, nil, "crash", "#{e.class}: #{e.message}")
          e.backtrace.first(5).each { |l| reporter.say("    #{l}") }
        end
      else
        reporter.skip("#{missing.join(', ')} not installed; see ./prereqs")
      end
      seconds = Process.clock_gettime(Process::CLOCK_MONOTONIC) - started
      puts "  skipped: #{reporter.skipped}" if reporter.skipped
      @results << Result.new(name, reporter.findings, reporter.skipped,
                             seconds)
    end

    # Prints the summary, then again the findings that are not accepted, so
    # that they need not be looked for among the others. Returns the exit
    # status: 1 if any of them is an error, otherwise 0.
    def finish
      stale = @accepted.unused(@results.reject(&:skipped).map(&:name))
      unless stale.empty?
        puts "", "== accepted.yml =="
        stale.each do |e|
          puts "  warning: entry matched nothing: #{e['check']} " \
               "#{e['rule']} #{e['path']} #{e['match']}".rstrip
        end
      end

      puts "", "== #{@title}: summary =="
      width = @results.map { |r| r.name.size }.max.to_i
      @results.each do |r|
        open = r.findings.reject(&:accepted)
        errors = open.count { |f| f.severity == :error }
        warnings = open.count { |f| f.severity == :warning }
        accepted = r.findings.count(&:accepted)
        status = if r.skipped then "SKIPPED"
                 elsif errors > 0 then "FAIL"
                 elsif warnings > 0 then "WARN"
                 else "ok"
                 end
        counts = r.skipped ? r.skipped :
          format("%d errors, %d warnings, %d accepted", errors, warnings,
                 accepted)
        puts format("  %-7s %-#{width}s  %s (%.1fs)", status, r.name, counts,
                    r.seconds)
      end
      puts "  warning: #{stale.size} unused entries in tools/accepted.yml" \
        unless stale.empty?

      unresolved = @results.map { |r| [r.name, r.findings.reject(&:accepted)] }
                           .reject { |_, findings| findings.empty? }
      puts "", "== #{@title}: unresolved findings ==" unless unresolved.empty?
      unresolved.each do |name, findings|
        puts "  #{name}"
        # Errors first; otherwise in the order in which they were found.
        findings = findings.partition { |f| f.severity == :error }.flatten(1)
        findings.first(REPEATED).each { |f| puts "    #{f}" }
        more = findings.size - REPEATED
        puts "    ... and #{more} more, above" if more > 0
      end

      failed = @results.any? do |r|
        r.findings.any? { |f| !f.accepted && f.severity == :error }
      end
      puts "", failed ? "#{@title} failed." : "#{@title} passed."
      failed ? 1 : 0
    end
  end
end
