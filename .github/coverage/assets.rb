# frozen_string_literal: true

require "formulary"
require "simulate_system"
require_relative "run"

os, arch = ARGV.shift(2).map(&:to_sym)
cpu = arch == :arm ? "aarch64" : "x86_64"
Homebrew::SimulateSystem.with(os: os, arch: arch) do
  ARGV.each do |name|
    resource = Formulary.factory("yungsnat/tap/#{name}").resource
    platform = os == :macos ? "apple-darwin" : "unknown-linux-musl"
    # Reformed Agent and PdfCraft CLI do not use a Rust target triple; PdfCraft CLI ships a universal macOS zip.
    suffix = if name == "reformed-agent"
      "-#{os == :macos ? "macos" : "linux"}-#{cpu}#{"-musl" if os == :linux}.tar.gz"
    elsif name == "pdfcraft-cli"
      os == :macos ? "-macos-universal.zip" : "-linux-#{cpu}.tar.gz"
    else
      "-#{cpu}-#{platform}.tar.gz"
    end
    abort "Unexpected release for #{name} on #{os}/#{arch}" unless resource.url.end_with?(suffix)

    resource.fetch
  end
end
