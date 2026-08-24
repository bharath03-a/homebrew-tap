class Gitcortex < Formula
  desc "Git-aware code knowledge graph — incremental AST indexing on every commit, MCP server for AI assistants"
  homepage "https://github.com/bharath03-a/GitCortex"
  version "0.7.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.5/gitcortex-aarch64-apple-darwin.tar.xz"
      sha256 "a682eae8858f3003015ff97547719499caeb2438b4eb3cd879b263db456867d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.5/gitcortex-x86_64-apple-darwin.tar.xz"
      sha256 "c76322827d9fa80a1139e4dbc6979f8bd18ca933f9b59f7fd6f359d374c83b2a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.5/gitcortex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3d87c8b621c5080a3462bd8c570eb9ddb6189dfb03e750c11e10219147f58b75"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.5/gitcortex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "905d9c40b40ca263e88e512ecb701b1890d25a5916713fc372722ffed81d4a5a"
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
