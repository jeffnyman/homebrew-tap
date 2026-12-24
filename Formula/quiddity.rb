class Quiddity < Formula
  desc "Inform 7 toolchain in C#: compiles, releases and plays Inform stories"
  homepage "https://github.com/jeffnyman/quiddity"
  url "https://github.com/jeffnyman/quiddity/archive/refs/tags/v0.11.0.tar.gz"
  sha256 "2b61cff2913084539ed26b72024007e436efa167e1e5cfb73a3c14c9d0cfaeee"
  license "Artistic-2.0"
  head "https://github.com/jeffnyman/quiddity.git", branch: "main"

  depends_on "dotnet@10" => :build

  # On macOS, Quiddity is built and tested only for Apple silicon
  on_macos do
    depends_on arch: :arm64
  end

  def install
    ENV.prepend_path "PATH", Formula["dotnet@10"].opt_bin
    ENV["DOTNET_CLI_TELEMETRY_OPTOUT"] = "1"
    rid = if OS.mac?
      "osx-arm64"
    else
      Hardware::CPU.arm? ? "linux-arm64" : "linux-x64"
    end
    system "bash", "tools/package.sh", rid, version.to_s, "dist"
    # The programs find Inform's resources (Internal) beside themselves, so they stay
    # together in libexec, run from bin by small scripts
    libexec.install Dir["dist/quiddity-#{version}-#{rid}/*"]
    bin.write_exec_script libexec/"quiddity", libexec/"quiddity-inbuild", libexec/"quiddity-lsp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quiddity --version")
    system bin/"quiddity-inbuild", "-create", "Hello.inform"
    system bin/"quiddity-inbuild", "-build", "-project", "Hello.inform"
    assert_path_exists testpath/"Hello.inform/Build/output.ulx"
  end
end
