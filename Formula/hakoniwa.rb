class Hakoniwa < Formula
  desc "Isometric pixel-art virtual office TUI that shows your Claude and Gemini agents at work"
  homepage "https://github.com/planktonsoft/hakoniwa"
  version "0.9.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.9.0/hakoniwa-aarch64-apple-darwin.tar.xz"
    sha256 "75dd410fb475eba9a38a11f393fb1318d7a25cc7eaac92ebd3befb24c36cb247"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.9.0/hakoniwa-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b42266fca1f97b0e82da7a6be3e765e9a9e518f989b6c833f40a3e8b509fbd26"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.9.0/hakoniwa-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "72aaba1b4bebd5b27d53a4c1b1a36ca06c08e87037bed8af706b4abf4c615215"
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
