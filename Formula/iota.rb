class Iota < Formula
  desc "An agent CLI for the terminal"
  homepage "https://iota.sh"
  version "0.16.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.16.0/iota-aarch64-apple-darwin.tar.xz"
      sha256 "f5489a496008c2826e4ae36fdc3fcd54cb943a8964046addea7846c67dc720a2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.16.0/iota-x86_64-apple-darwin.tar.xz"
      sha256 "a5b9daed5307a9f4772350f56eb4109345a02026592e58c8292bc48f3681e66f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.16.0/iota-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1f6f77076a5cdae4ab9bef3c0fa545b9a3745b0bfaff55434ddc23edc5f49526"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.16.0/iota-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "39834ffa88751f651c82667948b1928450a5f943fd227fd22645b762bd5bf867"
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
