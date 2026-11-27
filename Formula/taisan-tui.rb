class TaisanTui < Formula
  desc "taisan management console"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-tui-aarch64-apple-darwin.tar.xz"
      sha256 "a387cb99ae3f92a643786099f8e23e3a15b6e729ac08f47be07303b19538e993"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-tui-x86_64-apple-darwin.tar.xz"
      sha256 "18f7c535ba514a281c92f8eef80458365efa3693e9c56eb552db376849a6881f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bf1e95212cef63ee798b1877f33c322c5fceb16dfe7898aefb1abfaffc51be72"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f624024ae9b6c9d76fee647bdf6789265ef7fef4682e2178636e8d24a692cd89"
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
