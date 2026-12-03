class Gloss < Formula
  desc "Terminal viewer for Markdown, math, diagrams, images, and code"
  homepage "https://github.com/garlab/gloss"
  url "https://github.com/garlab/gloss/releases/download/v0.2.5/gloss-0.2.5-source.tar.gz"
  sha256 "2ba214173425674edb2aa2b3ae3c07d2e26ea942442686420aacc0bac06f31b9"
  license "MIT"

  bottle do
    root_url "https://github.com/garlab/homebrew-tap/releases/download/gloss-0.2.5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "943f344fc7a2fd21d9966f08fd430d22b635a9ae650d329d87370b76c19651c0"
    sha256 cellar: :any,                 x86_64_linux: "1b375f2ab5227f5e8b5de0bf56ad6a5f897406fb45e8ba8d5d48beacedc2513c"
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
