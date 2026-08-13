class Gitcortex < Formula
  desc "Git-aware code knowledge graph — incremental AST indexing on every commit, MCP server for AI assistants"
  homepage "https://github.com/bharath03-a/GitCortex"
  version "0.7.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.1/gitcortex-aarch64-apple-darwin.tar.xz"
      sha256 "dd2c4cd987d5b11ecb3284cb43163c0036c6666286b40c675b37a0f244f9c2bc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.1/gitcortex-x86_64-apple-darwin.tar.xz"
      sha256 "fd7af09756573bbaa4d0ab8626792ee1372e8846563bee38e345ef8f2093310d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.1/gitcortex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5efa03613dd03584e793b6b322155ca00e49a471a2cf6c350de6c3593375e741"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.1/gitcortex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "64f5c17202e5ef0a23c2928bd1aa145186d074f2c885c185bb865f19ea0ffa51"
    end
  end
  license "MIT"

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
    bin.install "gcx" if OS.mac? && Hardware::CPU.arm?
    bin.install "gcx" if OS.mac? && Hardware::CPU.intel?
    bin.install "gcx" if OS.linux? && Hardware::CPU.arm?
    bin.install "gcx" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
