class YkNudge < Formula
  desc "Flash the screen when an SSH FIDO security key is waiting for a touch"
  homepage "https://github.com/choo121600/yk-nudge"
  url "https://github.com/choo121600/yk-nudge/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "97c5d208bff259ee50bb6139c2a386f058d0b96266e18c3b7099343975032ec1"
  license "MIT"
  head "https://github.com/choo121600/yk-nudge.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  def caveats
    <<~EOS
      To get notified when OpenSSH waits for a security key touch, add to your shell rc:
        export SSH_SK_HELPER="#{HOMEBREW_PREFIX}/bin/yk-nudge-sk-helper"

      Then check the setup with:
        yk-nudge doctor
        yk-nudge test 3
    EOS
  end

  test do
    assert_match "real ssh-sk-helper", shell_output("#{bin}/yk-nudge doctor")
    assert_predicate bin/"yk-nudge-sk-helper", :symlink?
  end
end
