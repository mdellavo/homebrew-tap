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
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.17.0/markdown-viewer-aarch64-apple-darwin.tar.gz"
      sha256 "4064b1aa33985b949aef817930e9dba3ccc0d23d744e10724dc6a92b12d668cd"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.17.0/markdown-viewer-x86_64-apple-darwin.tar.gz"
      sha256 "525f3ef833c1c59ca14517fb6e8504cf7237d6201aa3d0c20b8f786442ee4e47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.17.0/markdown-viewer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82b884926bbca4bac2346e5a7edc2506853de218e0e0a960b20a79962fe6fbb6"
    end
    on_intel do
      url "https://github.com/mdellavo/markdown-viewer/releases/download/v0.17.0/markdown-viewer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d617da276cef8e84f91ea519953c01adce0f66724e3896fe61313b402b005280"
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
