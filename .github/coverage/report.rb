# frozen_string_literal: true

require "json"

coverage = Dir["Formula/**/*.rb"].sort.to_h { |path| [path, Hash.new(0)] }
abort "No formulae to measure" if coverage.empty?

Dir[(HOMEBREW_CACHE/"formula-coverage/*.json").to_s].each do |report|
  JSON.parse(File.read(report)).each do |path, lines|
    counts = coverage.fetch(path)
    lines.each_with_index { |hits, index| counts[index + 1] += hits unless hits.nil? }
  end
end

File.open(ARGV.fetch(0), "w") do |report|
  coverage.each do |path, counts|
    abort "No line measurements for #{path}" if counts.empty?

    report.puts "SF:#{path}"
    counts.sort.each { |line, hits| report.puts "DA:#{line},#{hits}" }
    report.puts "LF:#{counts.size}", "LH:#{counts.values.count(&:positive?)}", "end_of_record"
    missed = counts.select { |_, hits| hits.zero? }.keys.sort
    abort "#{path} missed lines #{missed.join(", ")}" unless missed.empty?
  end
end
