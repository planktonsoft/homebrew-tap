class Reqtuitui < Formula
  desc "A terminal UI for making HTTP requests"
  homepage "https://github.com/planktonsoft/reqtuitui"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.5.0/reqtuitui-aarch64-apple-darwin.tar.xz"
      sha256 "02ecdd2477fcb280e067ee63822eb2d67d5164734c91c869a17440daa603663a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.5.0/reqtuitui-x86_64-apple-darwin.tar.xz"
      sha256 "0a7275059cfbe5801df86c0b7d7c87365aaa4439806fa8177c46e18e6f6a2f9f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.5.0/reqtuitui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "34272e3886b1edd3b5d3813d27b41cef29bc6ea5df6f6943a0cfca9a411d4ef0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.5.0/reqtuitui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1cae5545f9e81e88ace7f54c7c1e1ed6fa75f36edf187c07b76cf9c68685a593"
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
