class Envit < Formula
  desc "A secret-backed .env materializer"
  homepage "https://github.com/daiconic/envit"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/daiconic/envit/releases/download/v0.1.0/envit-aarch64-apple-darwin.tar.xz"
      sha256 "5d37fabfe6451ae151d88cf946a68682c5efa0e7921f7232bf18cde58bd6e413"
    end
    if Hardware::CPU.intel?
      url "https://github.com/daiconic/envit/releases/download/v0.1.0/envit-x86_64-apple-darwin.tar.xz"
      sha256 "6664a5bfcf70531eadc1b179d202367aace1649d3941febacbb5f647ab744fa0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/daiconic/envit/releases/download/v0.1.0/envit-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "37e36c34e1198bf4a741e7b12d5872b62adb9cb7498e72eb91fff77a22607683"
    end
    if Hardware::CPU.intel?
      url "https://github.com/daiconic/envit/releases/download/v0.1.0/envit-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d6c88bdb6623f5e88f51e5767df1a1dca04d404ee7a2622efa6a4fa33eb24ba0"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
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
    bin.install "envit" if OS.mac? && Hardware::CPU.arm?
    bin.install "envit" if OS.mac? && Hardware::CPU.intel?
    bin.install "envit" if OS.linux? && Hardware::CPU.arm?
    bin.install "envit" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
