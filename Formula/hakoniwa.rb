class Hakoniwa < Formula
  desc "Isometric pixel-art virtual office TUI that shows your Claude and Gemini agents at work"
  homepage "https://github.com/planktonsoft/hakoniwa"
  version "0.8.1"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.8.1/hakoniwa-aarch64-apple-darwin.tar.xz"
    sha256 "629980cf4bbd437216bdb370e0101a60b0c6053c307c8ce9235c96103db99510"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.8.1/hakoniwa-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "742bd39ee2ae36c40be7a03db9cdb88d8dd5f15d0c6e1f2f629e0dc8e29d1bc2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.8.1/hakoniwa-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d6c7cf5da142e6406f902d73faa10b8c59b9bddc014f80972f9e9249d1d11d17"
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
