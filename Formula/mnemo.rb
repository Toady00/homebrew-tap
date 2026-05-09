class Mnemo < Formula
  desc "Record voice notes, transcribe them with ElevenLabs, and store them in Hindsight"
  homepage "https://github.com/Toady00/mnemo"
  license "MIT"

  head "https://github.com/Toady00/mnemo.git", branch: "main"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match "mnemo", shell_output("#{bin}/mnemo --version")
  end
end
