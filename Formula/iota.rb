class Iota < Formula
  desc "An agent CLI for the terminal"
  homepage "https://iota.sh"
  version "0.18.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.18.0/iota-aarch64-apple-darwin.tar.xz"
      sha256 "d92b25efd17ac6dc3addc6e217b6a326eea7b76023ce3370935ea4f2b6f200e6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.18.0/iota-x86_64-apple-darwin.tar.xz"
      sha256 "14cfd133dac370cb81b4adde986144de9448be20a817aa579b5754150a4c2a86"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.18.0/iota-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5dd82c575de26547ba70a6102083d81ba025bdc72ef32f5cfcc7e13c2b4d6e1b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.18.0/iota-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9c5591bef2bd5c8576e253cbbbed92f5181df211890030e32d66a51794c24282"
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
