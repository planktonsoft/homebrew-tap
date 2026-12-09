class Reqtuitui < Formula
  desc "A terminal UI for making HTTP requests"
  homepage "https://github.com/planktonsoft/reqtuitui"
  version "0.7.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.7.0/reqtuitui-aarch64-apple-darwin.tar.xz"
    sha256 "a7216c9927956bcd724c8c10800cc841bdceee8f6b0257246bd5908e9d7d5e0e"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.7.0/reqtuitui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b499f74e59d886a9408d175d6eaa1f82d93eb8954207d13ccabf58d484048f63"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.7.0/reqtuitui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a6fa5dca75556f45ffb57ba023ad15ff28f137b92c3deca845f64a9403d25496"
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
