class Iota < Formula
  desc "An agent CLI for the terminal"
  homepage "https://iota.sh"
  version "0.14.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.14.2/iota-aarch64-apple-darwin.tar.xz"
      sha256 "d860fa864739d6340d89b1c1cdb4a7cf609fae04ac6747f32cca1b5506747316"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.14.2/iota-x86_64-apple-darwin.tar.xz"
      sha256 "0c4c6c28c56f084086c5e2afe6c52a5f8ab25627927b59a1181d77f688406da7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.14.2/iota-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "adce4abe244a79a154e482955224c6471b4579ee365c08cfe3d8dbd08e7a7df6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.14.2/iota-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5b13012f8e7d4ed07979748d02064e30d335340242e6e61c64a291a25cedde7e"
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
