class PublicIssueSelector < Formula
  desc "public-issue-selector — taisan reference Selector adapter"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-selector-aarch64-apple-darwin.tar.xz"
      sha256 "184e942f2e3beaf149ecc9a09a371f5b9bd075b8213dc7318bffe054983fa7b8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-selector-x86_64-apple-darwin.tar.xz"
      sha256 "e182893855c0431c656680e5a5ab3bbe2727faa5c5773defeb736d8aad54ea6e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-selector-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3116fede992b0f0e661d0327516e2d0dce7fbb6064b9bb96ef90c79a7e6db762"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.3.0/workloop-selector-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "99dd8d021e11ef2071ea39c5c6eca6830c869dd6e70062ff2da4620303fd00a2"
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
