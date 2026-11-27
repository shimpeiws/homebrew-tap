class Taisan < Formula
  desc "taisan command-line interface"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-cli-aarch64-apple-darwin.tar.xz"
      sha256 "ae503b4e3f9f1915c1eee56e4973f678bdf6aaa3b3309843f9215cfa520e9c85"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-cli-x86_64-apple-darwin.tar.xz"
      sha256 "9a56f7cc94bdf364e65fd0837d7275fd0290164c7b9dc2ba7f571d4cb1750dcf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "765be9d6b1a6ee8bc2748b1bad180e401698ce535dc3b474a1d3d39ef9ffa68a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5b1c754d6cf74a88fe712dc535844b515743e1800d220a70827788bec54f3d9d"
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
