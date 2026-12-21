class Iota < Formula
  desc "An agent CLI for the terminal"
  homepage "https://iota.sh"
  version "0.16.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.16.2/iota-aarch64-apple-darwin.tar.xz"
      sha256 "6e206ed563a398e808892e36b11e6f319290289a396fe16ff7f6d3481cc8dc0a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.16.2/iota-x86_64-apple-darwin.tar.xz"
      sha256 "163017d21fbd978f6ed4814c3de268b850b4f7f8168d3bee57e7e8c560220b78"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.16.2/iota-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "393abd95e3c9575daa02df553d5a2d0dd714b082f5ece0f0bd5562656c2c8611"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.16.2/iota-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7f1123b7df689df24c52260b6d227216408f1e9262a00b21e29d9119afaf433f"
    end
  end
  license "MIT"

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
      bin.install "iota"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "iota"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "iota"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "iota"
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
