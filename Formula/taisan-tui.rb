class TaisanTui < Formula
  desc "taisan management console"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-tui-aarch64-apple-darwin.tar.xz"
      sha256 "0e8ed9ea3d437e8fb4dfad8638ff83af4679ec80b2f7ddd4a32e1e918560d42f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-tui-x86_64-apple-darwin.tar.xz"
      sha256 "07ef7ff1f5424d4675a4d6df8c0c70989b187e0cd755ab64b90e2c1460445144"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e713178643164b4e4d424c98310e4da4e2a03ba5dec65a6d95124d6f304c3b44"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a4f403ef51d85e7ee238fa8f98d23ef7152fa3fd0bb7b98f3c23b2d376beef42"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "taisan-tui"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "taisan-tui"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "taisan-tui"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "taisan-tui"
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
