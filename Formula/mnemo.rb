class Mnemo < Formula
  desc "Record voice notes, transcribe them with ElevenLabs, and store them in Hindsight"
  homepage "https://github.com/Toady00/mnemo"
  url "https://github.com/Toady00/mnemo/releases/download/v0.3.0/mnemo-aarch64-apple-darwin.tar.gz"
  sha256 "2db150c0e939e8e4c4fc4804379d8c17cb0cf15789c7dddccac7868fcc45f45c"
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
