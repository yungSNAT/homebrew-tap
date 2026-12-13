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
    abort "Unexpected release for #{name} on #{os}/#{arch}" unless resource.url.end_with?("-#{cpu}-#{platform}.tar.gz")

    resource.fetch
  end
end
