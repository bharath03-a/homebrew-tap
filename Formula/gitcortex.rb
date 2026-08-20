class Gitcortex < Formula
  desc "Git-aware code knowledge graph — incremental AST indexing on every commit, MCP server for AI assistants"
  homepage "https://github.com/bharath03-a/GitCortex"
  version "0.7.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.2/gitcortex-aarch64-apple-darwin.tar.xz"
      sha256 "764b30b2d874004f405a21863ff1809ff978b2cec1c6d0b887b6317c9e64a8de"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.2/gitcortex-x86_64-apple-darwin.tar.xz"
      sha256 "5d044dd0c7406ff0a22b965597ffa50e5944aa44a662a5c04d482718be2d4128"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.2/gitcortex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ee033f1ce0cd8a68148fc02a973ceba593ade937ba3d9ce8a0b313e1bb41aa47"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bharath03-a/GitCortex/releases/download/v0.7.2/gitcortex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ce787b8f76d54dfd538099017c7a4020b62e523e3fa11995cb313aa4f7b76117"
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
