class Flo < Formula
  desc "Command-line client for Florian LE BRENN's public portfolio API (florianlebrenn.fr)"
  homepage "https://florianlebrenn.fr"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.1.3/flo-aarch64-apple-darwin.tar.xz"
      sha256 "989af6a55e1ed9b1409fb42502da2c58c445c7f34e4bce9d22bdc25fbd74bb06"
    end
    if Hardware::CPU.intel?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.1.3/flo-x86_64-apple-darwin.tar.xz"
      sha256 "e9d04a726d8cb3b68625448c0229fa5345e04ccb58f25942b87ef00325ca7fb2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.1.3/flo-aarch64-unknown-linux-musl.tar.xz"
      sha256 "1f8bba3be09110b09a4b187090612f58fc828802ea006afcb8a718a5b0a61daa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.1.3/flo-x86_64-unknown-linux-musl.tar.xz"
      sha256 "c8dc6887fdd0d4fe99285d4116ed8b47ee156bc830584cd8818d8d9ed96d63bf"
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
