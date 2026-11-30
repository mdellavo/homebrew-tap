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
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.20.1/markdown-viewer-aarch64-apple-darwin.tar.gz"
      sha256 "977b51c21cc0a80ad0d01c9492b6e6fe1da23a50bde043d936c33b3aa49fd701"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.20.1/markdown-viewer-x86_64-apple-darwin.tar.gz"
      sha256 "e7e70a7fc8934926afc5e234674f40a476f3a00def7b6fa31e89a8773fcf615d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.20.1/markdown-viewer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae5aac97f023222a7507d046e14f1b3c8325fa20bb202bc0e49c8b663bac3071"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.20.1/markdown-viewer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf28fdb5fb9b6ef690df865ff09d92445aaa151a2ad4150ed058a2032731c5d4"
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
