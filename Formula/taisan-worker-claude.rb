class TaisanWorkerClaude < Formula
  desc "taisan-worker-claude — taisan reference Worker adapter"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/taisan-worker-claude-aarch64-apple-darwin.tar.xz"
      sha256 "0e9e75f243a6e5b8861a311f0b2c4ade7a0d55a575b77fc0f949256f262bcac9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/taisan-worker-claude-x86_64-apple-darwin.tar.xz"
      sha256 "2dcfa8c038cc7c05f35132036822aa45906fb23763b27fc3293c90f027b0feb3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/taisan-worker-claude-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f278d618905ff63ac8f9254bd78e1b0b6d8ab338188394f184c5666e08ea0c35"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/taisan-worker-claude-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bf927d43b1c483e2cc0055d1ed2a6c57d5f61fe2dd21cbd4a2d12123d9818e7e"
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
