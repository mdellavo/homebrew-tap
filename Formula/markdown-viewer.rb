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
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.18.0/markdown-viewer-aarch64-apple-darwin.tar.gz"
      sha256 "7f86913d681a5e5fd92d92fc812065c1cb837428c796db653a2d7c7e79f42c37"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.18.0/markdown-viewer-x86_64-apple-darwin.tar.gz"
      sha256 "01d91e87ba5b1abf6651bdf2fdb70fbf0bd09a4f3b093bee2889ccf87ca1fb91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.18.0/markdown-viewer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "14f0a9d08659209029209c5976e83d9ef5e714cc0c0aff62a364d9c4f3b3f689"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.18.0/markdown-viewer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0aa9fc4ab0827228a2e3915789dbcdbc56119a9feb59eac002953b5f62b3618c"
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
