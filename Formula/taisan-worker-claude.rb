class TaisanWorkerClaude < Formula
  desc "taisan-worker-claude — taisan reference Worker adapter"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/taisan-worker-claude-aarch64-apple-darwin.tar.xz"
      sha256 "93c9d3f15f1ed5ef7223f5379129620100dfac99eb7fdd8d438a5b130ca7023c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/taisan-worker-claude-x86_64-apple-darwin.tar.xz"
      sha256 "89edb6050e0a5b0db7e3ccf2def9c2b2bb3a878c9efe41b02246727d1df735fa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/taisan-worker-claude-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fd102ed35ab26a41faf024055dfd4ea986232721647e5823190ba3cb9fc3619c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/taisan-worker-claude-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d31e48f6ea7897b2d3668f1be1a2987e6a5dc126f00daf4e4f1bd27e44f5bcd9"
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
