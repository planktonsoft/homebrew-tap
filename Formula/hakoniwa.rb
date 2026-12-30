class Hakoniwa < Formula
  desc "Isometric pixel-art virtual office TUI that shows your Claude and Gemini agents at work"
  homepage "https://github.com/planktonsoft/hakoniwa"
  version "0.11.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.11.0/hakoniwa-aarch64-apple-darwin.tar.xz"
    sha256 "f5f60fb8d3a58a273f00b1cca85684c303059a7dc11453edff748bb261d88f52"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.11.0/hakoniwa-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7adc09952b1ea738270e1a5c433afdec87fed39bd78db7f1014abd8af8e572ab"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.11.0/hakoniwa-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "186a97810978f3e634bb0f3e7e5794181fd1e3aac5d9a373881c04fdc37f7b0b"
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
