class TaisanWorkerClaude < Formula
  desc "taisan-worker-claude — taisan reference Worker adapter"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/taisan-worker-claude-aarch64-apple-darwin.tar.xz"
      sha256 "22ee10f4d553426ad2e944ead64fd7e3aa1e02dd5aa68c034193bf76f1281907"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/taisan-worker-claude-x86_64-apple-darwin.tar.xz"
      sha256 "2d13e29f6ae1e232f95e257ae46a92a330cdc224ab629fa6f608b1c41929b62f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/taisan-worker-claude-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e497a8d146a6bb99b227b85977d8574ddf80af8998dd6a3fd8ac9485907d7d23"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/taisan-worker-claude-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "68becb9cc96c4851e9348d851b9c0bc5bec38396ecdb1e14eaca2cb398b36851"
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
      bin.install "taisan-worker-claude"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "taisan-worker-claude"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "taisan-worker-claude"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "taisan-worker-claude"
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
