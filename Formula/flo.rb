class Flo < Formula
  desc "Command-line client for Florian LE BRENN's portfolio API (florianlebrenn.fr)"
  homepage "https://florianlebrenn.fr"
  version "0.2.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.3/flo-aarch64-apple-darwin.tar.xz"
      sha256 "e7b0ebe08d6dee1627fd62f660c326d61621dcaf973c274cfbe1b95baec5715e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.3/flo-x86_64-apple-darwin.tar.xz"
      sha256 "39e6b1263b9fe902611b55cd7e4ba19372950f2420206ad1609d2b5f7a9c82b2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.3/flo-aarch64-unknown-linux-musl.tar.xz"
      sha256 "bec40b523451d99ea9f5f54fae7db405679e978abe792a491518863bd64ce684"
    end
    if Hardware::CPU.intel?
      url "https://github.com/florianlebrenn/flo/releases/download/v0.2.3/flo-x86_64-unknown-linux-musl.tar.xz"
      sha256 "780f306bd621937b1b5254111c20fc5173ccf007973fdaf70b9b800892c445f2"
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
