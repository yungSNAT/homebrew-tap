# frozen_string_literal: true

require "formulary"
require "simulate_system"
require_relative "run"

os, arch = ARGV.shift(2).map(&:to_sym)
cpu = arch == :arm ? "aarch64" : "x86_64"
Homebrew::SimulateSystem.with(os: os, arch: arch) do
  ARGV.each do |name|
    resource = Formulary.factory("yungsnat/tap/#{name}").resource
    abi = name == "alcuin" ? "gnu" : "musl"
    platform = os == :macos ? "apple-darwin" : "unknown-linux-#{abi}"
    # Reformed Agent names its archives by OS and CPU, without a Rust target triple.
    suffix = if name == "reformed-agent"
      "-#{os == :macos ? "macos" : "linux"}-#{cpu}#{"-musl" if os == :linux}.tar.gz"
    else
      "-#{cpu}-#{platform}.tar.gz"
    end
    abort "Unexpected release for #{name} on #{os}/#{arch}" unless resource.url.end_with?(suffix)

    resource.fetch
  end
end
