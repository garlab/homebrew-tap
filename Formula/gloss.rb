class Gloss < Formula
  desc "Terminal viewer for Markdown, math, diagrams, images, and code"
  homepage "https://github.com/garlab/gloss"
  url "https://github.com/garlab/gloss/releases/download/v0.2.4/gloss-0.2.4-source.tar.gz"
  sha256 "4828322755119b4533ad4bda9082351c9613efa613bdc4166c067e36be56644d"
  license "MIT"

  bottle do
    root_url "https://github.com/garlab/homebrew-tap/releases/download/gloss-0.2.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "893276998fba1445a2532d54443aaee2958c3df0d2b3f85e40230335d70644d3"
    sha256 cellar: :any,                 x86_64_linux: "522b196bf634fdbf8256642472ecbd347bb97c3f480097c0581e9622cba5db38"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gloss --version")
    (testpath/"sample.md").write("# Hello\n\nA **small** document.\n")
    assert_match "Hello", shell_output("#{bin}/gloss --output text sample.md")
    assert_equal (testpath/"sample.md").read, shell_output("#{bin}/gloss --output source sample.md")
  end
end
