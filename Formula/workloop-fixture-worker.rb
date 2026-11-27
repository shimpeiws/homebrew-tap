class WorkloopFixtureWorker < Formula
  desc "deterministic fixture Worker for taisan contract tests"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-fixture-worker-aarch64-apple-darwin.tar.xz"
      sha256 "563182b40658fdb66e070c28f0852efbe3c0819bab8246047abf034bd8f9a32f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-fixture-worker-x86_64-apple-darwin.tar.xz"
      sha256 "4531202b1b20f18c6b1f7ff4e5a3a38552b781cde452b3166e1b3cbc89f4c1cb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-fixture-worker-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cf4aad3707deca8ae462bd62605072662d09560e99ea5a705ef12e1ab0193625"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-fixture-worker-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a66010af9c27315072b2b74190c220a64dbb7f36fd7ed38253f524e88dbf887b"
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
      bin.install "workloop-fixture-worker"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "workloop-fixture-worker"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "workloop-fixture-worker"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "workloop-fixture-worker"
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
