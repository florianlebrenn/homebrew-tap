class Flo < Formula
  desc "Command-line client for Florian LE BRENN's portfolio API (florianlebrenn.fr)"
  homepage "https://florianlebrenn.fr"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.2/flo-aarch64-apple-darwin.tar.xz"
      sha256 "866f971a1cc38d39604042ce1c042e0b5373f22bdad089d0a6032fd4466654c3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.2/flo-x86_64-apple-darwin.tar.xz"
      sha256 "424c90fc46ada404bfe4646ca7be37e090b1818e2972a9269f9b6967595f3a66"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.2/flo-aarch64-unknown-linux-musl.tar.xz"
      sha256 "b240bc807d72075cf96ead39c79df3a2fc0de28ab27219970a1efc43ccf96026"
    end
    if Hardware::CPU.intel?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.2/flo-x86_64-unknown-linux-musl.tar.xz"
      sha256 "4489997c82bfcc7c83db3216b2ac45b65eeab6b26964ff76f8d466693e8a51c7"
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
