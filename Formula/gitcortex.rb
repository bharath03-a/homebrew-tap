class Gitcortex < Formula
  desc "Git-aware code knowledge graph — incremental AST indexing on every commit, MCP server for AI assistants"
  homepage "https://github.com/bharath03-a/GitCortex"
  version "0.7.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.6/gitcortex-aarch64-apple-darwin.tar.xz"
      sha256 "a5d82ff9019b2ceb609a881faef05440b9585a6c4d38b522a3873791dd7275f2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.6/gitcortex-x86_64-apple-darwin.tar.xz"
      sha256 "c23ffc41b2032d60201bd43ae8e7ebd98a017899dd39a7e2268981408f7ee45e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.6/gitcortex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "92ad7439918fa093927e5c990a6980cdaef4a100a45ae38254c0ee589a2642c6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.6/gitcortex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "559d3331ed942d5ad36eac3287b6c17dd57ad361c1535028f59b703a135cc5db"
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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "gcx"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "gcx"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gcx"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gcx"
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
