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
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.20.0/markdown-viewer-aarch64-apple-darwin.tar.gz"
      sha256 "0bd3dc30ce1ce93d0506bf526bb034f1b1b2b8743f708313a6e49e9096160d23"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.20.0/markdown-viewer-x86_64-apple-darwin.tar.gz"
      sha256 "fc59928cc6acae4158b8d96395175627c719fa8742057df3425f2e69fe6afa4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.20.0/markdown-viewer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c75ef6e286b106cb8ae863745ded08bcea1e172224ec2248a17d980a98b33cb"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.20.0/markdown-viewer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0fc57bc36933c63cedf16010adde7bb43e7f57022c7e0ffd22eda44360510e13"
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
