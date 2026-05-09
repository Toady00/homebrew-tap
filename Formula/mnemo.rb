class Mnemo < Formula
  desc "Record voice notes, transcribe them with ElevenLabs, and store them in Hindsight"
  homepage "https://github.com/Toady00/mnemo"
  url "https://github.com/Toady00/mnemo/releases/download/v0.1.0/mnemo-aarch64-apple-darwin.tar.gz"
  sha256 "fb4138f3607cc95e28f606cfb4819c898e208c950a5f454d50122643e533ecdf"
  license "MIT"

  head "https://github.com/Toady00/mnemo.git", branch: "master"

  depends_on "rust" => :build if build.head?
  depends_on arch: :arm64
  depends_on :macos

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: ".")
    else
      bin.install "mnemo"
    end
  end

  test do
    assert_match "mnemo", shell_output("#{bin}/mnemo --version")
  end
end
