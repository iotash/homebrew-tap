class Iota < Formula
  desc "An agent CLI for the terminal"
  homepage "https://iota.sh"
  version "0.16.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.16.1/iota-aarch64-apple-darwin.tar.xz"
      sha256 "9d0d93c91af856c9868ca67b42de16f9943ce8d636d677e5b0a81ad4ea04fb78"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.16.1/iota-x86_64-apple-darwin.tar.xz"
      sha256 "116af8ba874e3b31aa599190d0b8f76b9b38c92d40779d40ec476154edd8aa40"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.16.1/iota-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8bae513132ee99b6d32e0f486d337e805f08f65283ee67eac870d15f425f6ded"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.16.1/iota-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f164f2736ed25069943b5ce842277580bfc6682aaeb0e1f952420d2f993a3730"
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
