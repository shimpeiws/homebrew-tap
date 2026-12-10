class PublicIssueSelector < Formula
  desc "public-issue-selector — taisan reference Selector adapter"
  homepage "https://github.com/ttbc-dev/taisan"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/workloop-selector-aarch64-apple-darwin.tar.xz"
      sha256 "bc501a8cad90f1208252726c0d35e2f2580dcabb71cdd50c506db31031a66170"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/workloop-selector-x86_64-apple-darwin.tar.xz"
      sha256 "56490e257425f71a259acbbdc3c30d49bd03b66141e0d22ab603cff9d7dc4c25"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/workloop-selector-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ea566ad2dc0235857b4e7c3e3d5fe75250d1bcd7351f4bf9e9c0086dcafacc01"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ttbc-dev/taisan/releases/download/v0.4.1/workloop-selector-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6fc0f691495599e0e98cdf23587cf0297d314a676b9fd10a9d9abb2764f194a6"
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
