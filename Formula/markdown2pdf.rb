class Markdown2pdf < Formula
  desc "Create PDF with Markdown files (a md to pdf transpiler)"
  homepage "https://github.com/theiskaa/markdown2pdf"
  version "1.6.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theiskaa/markdown2pdf/releases/download/v1.6.4/markdown2pdf-aarch64-apple-darwin.tar.xz"
      sha256 "35124d4c644c4c4e5ee8e4b7317fdd9734863ee0760dc2951341a1bb3f930e41"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theiskaa/markdown2pdf/releases/download/v1.6.4/markdown2pdf-x86_64-apple-darwin.tar.xz"
      sha256 "6517274e4a5b018be926e87f64f51c141d675a12126b13cfbe1df20abeebf43a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theiskaa/markdown2pdf/releases/download/v1.6.4/markdown2pdf-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c2a1c38e49f19af641c9545dd71187464e4c1cb48c94fac65bd3e024cd37387c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theiskaa/markdown2pdf/releases/download/v1.6.4/markdown2pdf-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "03f03084915dcdfcf83da9ff15ba6e5aaba0c4e4cccab2ff7c6b278b78ada6f0"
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
