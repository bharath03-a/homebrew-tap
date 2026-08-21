class Gitcortex < Formula
  desc "Git-aware code knowledge graph — incremental AST indexing on every commit, MCP server for AI assistants"
  homepage "https://github.com/bharath03-a/GitCortex"
  version "0.7.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.3/gitcortex-aarch64-apple-darwin.tar.xz"
      sha256 "f3b97d7bf60a9b33506e16ea6c16002ed53dda06957d7422e2368ec83878f6a2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.3/gitcortex-x86_64-apple-darwin.tar.xz"
      sha256 "bc3809011222ab77ee82388a352f7d1b2e7071f5d92d6950ad28ff8b57a56638"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.3/gitcortex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ac85e75241ec3760e26b137f9b6da79885b7a86776d76a0f2a7954e6d3fddba4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.3/gitcortex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ef565cdf6ec14178b972f588b25208ec33c65c4e2ddae5092a618c831ca70b8e"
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
