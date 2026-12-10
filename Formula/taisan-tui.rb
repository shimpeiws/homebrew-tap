class TaisanTui < Formula
  desc "taisan management console"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/workloop-tui-aarch64-apple-darwin.tar.xz"
      sha256 "a747652e1b57612cfead24d459972a5602b6bc6805fe5e9d3b410552e8dbc8ef"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/workloop-tui-x86_64-apple-darwin.tar.xz"
      sha256 "7ae2397ad0e168d4190a73006fa8f40a5b6511e10910abfdc0edae7d04688bec"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/workloop-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8c7fbbf0b56920ddc2ae30615c4a04fb439cd8bd6994d4644ed6c1f9b67d5bf1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/workloop-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "db324e470be45c605649c5e424b4763f6e9b152d9e31fd961417e7260f5e3a83"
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
