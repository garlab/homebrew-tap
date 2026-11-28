class Probl < Formula
  desc "Probabilistic programming language for models and forecasts"
  homepage "https://probl.dev"
  url "https://github.com/garlab/probl/releases/download/v0.7.0/probl-0.7.0-source.tar.gz"
  sha256 "1a76ef8541b5a15eb9e7fa869153e90559b204573c1c398410dd52a92c0a8c4e"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/garlab/homebrew-tap/releases/download/probl-0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "da14d5fe6af83b0a3d98c285627e810dcf7b5acb1d0694de91dd0f783c9985b3"
    sha256 cellar: :any,                 x86_64_linux: "31c1f2b66dbb3c1060f219fb34abcdca20a6169255a805324bb8c83258b18728"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/probl-cli")
  end

  test do
    (testpath/"model.probl").write <<~EOS
      let total ~ 2d6
      report total >= 10 as "Rolling 10 or more"
    EOS
    assert_match "16.67%", shell_output("#{bin}/probl run model.probl")
  end
end
