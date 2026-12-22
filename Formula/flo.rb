class Flo < Formula
  desc "Command-line client for Florian LE BRENN's portfolio API (florianlebrenn.fr)"
  homepage "https://florianlebrenn.fr"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.1/flo-aarch64-apple-darwin.tar.xz"
      sha256 "36e079c6afcb7a698827aa13bf9f66e0c5a6f4682339caf328fd76c1a4fd7891"
    end
    if Hardware::CPU.intel?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.1/flo-x86_64-apple-darwin.tar.xz"
      sha256 "539221874ec52fda6ef7dfc478cc9c04a1ee0296ceb73c93b728af452b5d5627"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.1/flo-aarch64-unknown-linux-musl.tar.xz"
      sha256 "da0509d630118c593ce2323743f50a8a10641ad1350c73227097b920e95d7a94"
    end
    if Hardware::CPU.intel?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.1/flo-x86_64-unknown-linux-musl.tar.xz"
      sha256 "022518e617f2a1acde738a05ec03016127fc34af72773a38dbe6826736640f13"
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
