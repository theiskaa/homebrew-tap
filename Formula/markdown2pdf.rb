class Markdown2pdf < Formula
  desc "Create PDF with Markdown files (a md to pdf transpiler)"
  homepage "https://github.com/theiskaa/markdown2pdf"
  version "1.6.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theiskaa/markdown2pdf/releases/download/v1.6.3/markdown2pdf-aarch64-apple-darwin.tar.xz"
      sha256 "8c92259c996ab47c003a05dae33068c5932f0351852639979a39a25090dd7da5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theiskaa/markdown2pdf/releases/download/v1.6.3/markdown2pdf-x86_64-apple-darwin.tar.xz"
      sha256 "09ed0c22b42560587a0b70348d6ab89f3c79eafa545c5498d57db465b44c2045"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theiskaa/markdown2pdf/releases/download/v1.6.3/markdown2pdf-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8333f2f9289bbb1429a042bc85b236b5b7bd3f61b726fced724d271af14d5a74"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theiskaa/markdown2pdf/releases/download/v1.6.3/markdown2pdf-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "68797724f47428e3d890e8408d6262024f3e8e2e059f08817e97f1cd9c69ced5"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "markdown2pdf"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "markdown2pdf"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "markdown2pdf"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "markdown2pdf"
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
