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
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.19.0/markdown-viewer-aarch64-apple-darwin.tar.gz"
      sha256 "56b19aa15230566a68e3aa4b9bebc1dd2e6da132fb390b1e0838fabd3592cb21"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.19.0/markdown-viewer-x86_64-apple-darwin.tar.gz"
      sha256 "0570def9acc7adea3ee77ad1e4054f55b6b9717516ea88d3b88152d666f27eb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.19.0/markdown-viewer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "34f3faae3df1b4af6e387c590d137c7edf9b0e1073967c58fb7a5ab82616f923"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.19.0/markdown-viewer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e9c02529ddba3586aa750de13351ff9ccc48af44a52d11c3fab7ca379fa1bf9"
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
