# frozen_string_literal: true

script = File.expand_path(__FILE__)
if File.expand_path($PROGRAM_NAME) == script
  command = ARGV.first
  abort "Expected install or test" unless %w[install test].include?(command)

  ENV["HOMEBREW_COMMAND"] = command
  exec(*HOMEBREW_RUBY_EXEC_ARGS, "-r", script, "--", (HOMEBREW_LIBRARY_PATH/"brew.rb").to_s, *ARGV)
end

require "coverage"
require "json"

# Homebrew launches a separate Ruby process for each build and test.
unless defined?(HOMEBREW_RUBY_EXEC_ARGS)
  TracePoint.new(:line) do |trace|
    next unless defined?(HOMEBREW_RUBY_EXEC_ARGS)

    trace.disable
    args = HOMEBREW_RUBY_EXEC_ARGS
    class Object
      remove_const(:HOMEBREW_RUBY_EXEC_ARGS)
    end
    Object.const_set(:HOMEBREW_RUBY_EXEC_ARGS, [*args, "-r", script].freeze)
  end.enable
end

Coverage.start(lines: true, eval: true)
at_exit do
  next unless defined?(HOMEBREW_TAP_DIRECTORY)

  prefix = "#{HOMEBREW_TAP_DIRECTORY}/yungsnat/homebrew-tap/"
  records = {}
  Coverage.result.each do |file, data|
    next unless file.start_with?("#{prefix}Formula/") && file.end_with?(".rb")

    records[file.delete_prefix(prefix)] = data.fetch(:lines)
  end
  unless records.empty?
    File.write(HOMEBREW_CACHE/"formula-coverage/#{Process.pid}.json", JSON.generate(records))
  end
end
