class Flo < Formula
  desc "Command-line client for Florian LE BRENN's portfolio API (florianlebrenn.fr)"
  homepage "https://florianlebrenn.fr"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.0/flo-aarch64-apple-darwin.tar.xz"
      sha256 "3a20a55a2c103a151a33049cfc90c14c6d4288e3f016c1071c925963a69ab1be"
    end
    if Hardware::CPU.intel?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.0/flo-x86_64-apple-darwin.tar.xz"
      sha256 "b8088f67a57227bf4dd48068f4d8663a042a24ba747363c2ae5920919845e254"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.0/flo-aarch64-unknown-linux-musl.tar.xz"
      sha256 "789dfdbec3a42f3575fca7bfe47c83675358f5d887318ced4b72299fa58feb09"
    end
    if Hardware::CPU.intel?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.0/flo-x86_64-unknown-linux-musl.tar.xz"
      sha256 "93778477937c9b3be25412bc49488e83901058a80d976c1297c79ed6d8a58515"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "flo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "flo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "flo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "flo"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
