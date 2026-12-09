class Reqtuitui < Formula
  desc "A terminal UI for making HTTP requests"
  homepage "https://github.com/planktonsoft/reqtuitui"
  version "0.6.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.6.0/reqtuitui-aarch64-apple-darwin.tar.xz"
    sha256 "6b5351e2f132703473c1bf5cbac9b01cc3db7013c2a6724b82a44abfafda8561"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.6.0/reqtuitui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "03dcfa7d7c9134d26fc4f59f339e6906afffa65136bd7391f013140f9b1a1297"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planktonsoft/reqtuitui/releases/download/v0.6.0/reqtuitui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2bed7a9bf7ab38ec33fd9f72f42c1027713c8c5ebe320307821e66abeb3c08ad"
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
