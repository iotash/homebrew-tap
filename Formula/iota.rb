class Iota < Formula
  desc "An agent CLI for the terminal"
  homepage "https://iota.sh"
  version "0.15.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.15.0/iota-aarch64-apple-darwin.tar.xz"
      sha256 "3191cac4f3ff045bc900393a5feb32a12acfe9be4879ac0011821da4a4d241cb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.15.0/iota-x86_64-apple-darwin.tar.xz"
      sha256 "99f612cf43a803955cc7ff4b81873c057a54ccf6d7854d8991f7d152feb2c44d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.15.0/iota-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1f11f470f48d498baae0699a3b4630e1b553af345f7355e4635e092278101b0a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.15.0/iota-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "77c6d025e73426bf8f474827751ef524da3df44a814a86f4263202f8c867fd1b"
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
