class Gitcortex < Formula
  desc "Git-aware code knowledge graph — incremental AST indexing on every commit, MCP server for AI assistants"
  homepage "https://github.com/bharath03-a/GitCortex"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.0/gitcortex-aarch64-apple-darwin.tar.xz"
      sha256 "b7bbedc04bd78b2caab0e3180902600168a6a14d565662d23ad2872f77e874c1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.0/gitcortex-x86_64-apple-darwin.tar.xz"
      sha256 "5f3784d240b5ec4b4d1ea1b128fb6133733130c22d080b609ba3cbb797ba0e5f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.0/gitcortex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e7b1c9ded6041ddf3e5a962d104c30097e6d84e7bd327a61322b29be137c59fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.0/gitcortex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "437097313aec7f8be25fbf24a86860b10fbe849579ebf40d5b803ea55facfa90"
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
