class Reqtuitui < Formula
  desc "A terminal UI for making HTTP requests"
  homepage "https://github.com/planktonsoft/reqtuitui"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.3.0/reqtuitui-aarch64-apple-darwin.tar.xz"
      sha256 "de5afbd22b6246ca548eaf43b1adf547c31780e940f0ad084cabfa6765cdee8b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.3.0/reqtuitui-x86_64-apple-darwin.tar.xz"
      sha256 "ece29b11b5a5e7cbcccfa787694d4603b59823e0799f2eebe2fd24b8524f9e55"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.3.0/reqtuitui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fbbb219478f5fced4b3cad2c899c2244b2f7941a7a536d814f89a94c1f22f012"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.3.0/reqtuitui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aa8c35092653af58ca4099972b431244ab39f854d56411812366acc32858246c"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "reqtuitui"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "reqtuitui"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "reqtuitui"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "reqtuitui"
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
