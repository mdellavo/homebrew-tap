class MarkdownViewer < Formula
  desc "Render a Markdown file with GitHub styling and live-reload it in your browser"
  homepage "https://github.com/mdellavo/markdown-viewer"
  license "MIT"

  head do
    url "https://github.com/mdellavo/markdown-viewer.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.18.1/markdown-viewer-aarch64-apple-darwin.tar.gz"
      sha256 "3d925d995977381e459276de3a5d14528345dffcec7742b08d094a7aed7fd1f3"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.18.1/markdown-viewer-x86_64-apple-darwin.tar.gz"
      sha256 "e4dd12812af6c85eee75922935af5b15e7c817cef877e7d1be702f70326ee983"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.18.1/markdown-viewer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "764e6384569a5abd833eabe1b19fb485c739179007a23d43400928eea80d3ebf"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.18.1/markdown-viewer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80e01e032a5f0503ea415a0ee49c283eb19e1f11331e38ef0537168a6eff7cbc"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "markdown-viewer"
    end
    bash_completion.install "completions/markdown-viewer.bash" => "markdown-viewer"
    zsh_completion.install "completions/_markdown-viewer"
    fish_completion.install "completions/markdown-viewer.fish"
    man1.install "man/markdown-viewer.1"
  end

  def caveats
    <<~EOS
      On macOS, to open Markdown files from Finder (Open With, double-click,
      and a right-click Quick Action), run:
        markdown-viewer --install-finder
      Before uninstalling, remove it with:
        markdown-viewer --uninstall-finder
    EOS
  end

  test do
    (testpath/"test.md").write "# Hello"
    assert_match "<h1", shell_output("#{bin}/markdown-viewer #{testpath}/test.md -o -")
  end
end
