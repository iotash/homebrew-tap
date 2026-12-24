class Iota < Formula
  desc "An agent CLI for the terminal"
  homepage "https://iota.sh"
  version "0.17.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.17.0/iota-aarch64-apple-darwin.tar.xz"
      sha256 "b92eb6ae833b8dea2e306be3126dba13e9dabf7d9e5f487dddc29b1a33615f63"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.17.0/iota-x86_64-apple-darwin.tar.xz"
      sha256 "282ac8298590e030ca9e6510e9849892eacc28ffd0f183a488c094520fc89a97"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.17.0/iota-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9c78af93f0dcaca2b03e30a9dbd379cc8e87ac89846c1f3aff6b537276e9416c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.17.0/iota-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6d869f78ad38b450c0f88e1adc99e9b9a6e603631a8d4bcc5e8e89c5804ec822"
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
