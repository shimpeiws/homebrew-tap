class WorkloopFixtureWorker < Formula
  desc "deterministic fixture Worker for taisan contract tests"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-fixture-worker-aarch64-apple-darwin.tar.xz"
      sha256 "7066440850fd1716cbd94615bffc2dc0a14c704db78ff42000dd6b1e873f79a5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-fixture-worker-x86_64-apple-darwin.tar.xz"
      sha256 "084d74292d672775dd6ca784d53525165fff3ac6b6a15482b91a6b361c33ee40"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-fixture-worker-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4cbc1874ba59c508bb6f9bd96b917c976e125fb124a352ad2b795378090fbb82"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-fixture-worker-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0d13f60abe0cce9d022301460d6a59a3a74693629a9c488e8c7a89b276c52dab"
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
