class Reqtuitui < Formula
  desc "A terminal UI for making HTTP requests"
  homepage "https://github.com/planktonsoft/reqtuitui"
  version "0.13.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.13.0/reqtuitui-aarch64-apple-darwin.tar.xz"
    sha256 "3e0c51d7825ad1f5501fe0a0be17c124af97a01d093013b3f6f0d9d88f2ae498"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.13.0/reqtuitui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bc0700cdc48163d64167ed5232b3cde89120a9496bbcbee45b58886c1267e04e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.13.0/reqtuitui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "907787b334dbf03bd9812e030c81d7964943d7f532efdd6d425efc46e6fccf48"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
