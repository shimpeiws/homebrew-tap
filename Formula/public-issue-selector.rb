class PublicIssueSelector < Formula
  desc "public-issue-selector — taisan reference Selector adapter"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-selector-aarch64-apple-darwin.tar.xz"
      sha256 "02541f1d1be61e758ee53bbcf2c1f4fa48456aab2dad8f6965d2f1ba5bc25b29"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-selector-x86_64-apple-darwin.tar.xz"
      sha256 "ef622b636675e829bc609ce61a0d14b977633d1523a497b15bb4f905896da9d1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-selector-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "dee80a6f9bceb66cac74c8e0b757053c5f22ec89739252ea9948d98265d7cab7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.0/workloop-selector-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "81b490dc5fc392226bf5e56226fe693d391796652654499ecc3c2fd6f64dde1c"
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
      bin.install "public-issue-selector"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "public-issue-selector"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "public-issue-selector"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "public-issue-selector"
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
