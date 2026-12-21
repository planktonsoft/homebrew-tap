class Hakoniwa < Formula
  desc "Isometric pixel-art virtual office TUI that shows your Claude and Gemini agents at work"
  homepage "https://github.com/planktonsoft/hakoniwa"
  version "0.6.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.6.0/hakoniwa-aarch64-apple-darwin.tar.xz"
    sha256 "b43965c633ea3426d1007b9546f1d2d87154e17f58a2e6bdc2c3b36973c5de11"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.6.0/hakoniwa-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a1eda87089e1dc84b30f208e584457ae59fe74d22a58006731a5c67d06833bee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.6.0/hakoniwa-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6a0b125e5de1161c4785fcdb067ac16678066966e0b7688a99e688d37f0fb132"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "hakoniwa"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "hakoniwa"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "hakoniwa"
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
