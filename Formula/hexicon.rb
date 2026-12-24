class Hexicon < Formula
  desc "Writes interactive fiction: builds, plays, tests, and documents games"
  homepage "https://jeffnyman.github.io/hexicon/"
  url "https://github.com/jeffnyman/hexicon/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "2ac236a2b9830f2c85312ca66d59ad669733f87ec63ed61fcf95dda307e337d5"
  license "GPL-3.0-or-later"
  head "https://github.com/jeffnyman/hexicon.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/hexicon-cli")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hexicon --version")
    system bin/"hexicon", "new", "game"
    cd "game" do
      system bin/"hexicon", "build"
    end
  end
end
