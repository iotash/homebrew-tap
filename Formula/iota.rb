class Iota < Formula
  desc "An agent CLI for the terminal"
  homepage "https://iota.sh"
  version "0.15.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.15.1/iota-aarch64-apple-darwin.tar.xz"
      sha256 "7354b046be444cc0294299656060684471824a6e33e1f80f5f4108e0839bd067"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.15.1/iota-x86_64-apple-darwin.tar.xz"
      sha256 "91b93c67600f6f97a7bc47c778e36918cedc0faa1cf8d94c327d73c91cfb5b57"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iotash/iota/releases/download/v0.15.1/iota-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "768f5ddf350cdc01cca717cc96d83e61c0cf1b1f58cbd3669422165a4006be3c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iotash/iota/releases/download/v0.15.1/iota-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0d791317f30482b4dacd740047ef8650d38f2fbf9d92e1be507e33d0079c00ef"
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
