class Hakoniwa < Formula
  desc "Isometric pixel-art virtual office TUI that shows your Claude and Gemini agents at work"
  homepage "https://github.com/planktonsoft/hakoniwa"
  version "0.1.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.1.0/hakoniwa-aarch64-apple-darwin.tar.xz"
    sha256 "3b4ce2fd05c9221dd9ec19dc610e9f3bc21821b5b0d8a78ddff1dc73ebba4249"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.1.0/hakoniwa-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "824f737eee916415ef946551c883f1fee06cdb67364eebc6cabf444b13aab6a0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/hakoniwa/releases/download/v0.1.0/hakoniwa-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e389a203aaa1b7bb5ec443918bf1c8777aac9e69fc19f5bd8b18924c5103216a"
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
