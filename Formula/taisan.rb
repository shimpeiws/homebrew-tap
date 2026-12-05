class Taisan < Formula
  desc "taisan command-line interface"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-cli-aarch64-apple-darwin.tar.xz"
      sha256 "51f123e9cd78ff8bac973f3aab66eed3079c4cd16c6d981679ecab2ad54a363e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-cli-x86_64-apple-darwin.tar.xz"
      sha256 "2e9a93b0ec108951aa4c5b55d81afed7100a048b9fc35dfec59d248b30fd2620"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "528e349fe63ecefeecd2d6e6b667d5c99bd7340a00f3372e8743f78ff2ed112d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2698b032763fdb2968b7ac661cadce909548789c4c37aad62b3cc89ef94a458b"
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
      bin.install "taisan"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "taisan"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "taisan"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "taisan"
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
