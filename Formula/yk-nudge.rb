class YkNudge < Formula
  desc "Flash the screen when an SSH FIDO security key is waiting for a touch"
  homepage "https://github.com/choo121600/yk-nudge"
  license "MIT"

  if OS.mac?
    url "https://github.com/choo121600/yk-nudge/releases/download/v0.1.1/yk-nudge-v0.1.1-macos-universal.tar.gz"
    sha256 "21a8aea6929dda286c5c3a12fdd145f4503fd4b67bc2b39a7fc6b94dee6b9996"
  elsif Hardware::CPU.arm?
    url "https://github.com/choo121600/yk-nudge/releases/download/v0.1.1/yk-nudge-v0.1.1-linux-aarch64.tar.gz"
    sha256 "ee6e40826224c0fd894926a95dfdcbc24507fc21715c7759c8bafb0653c6d716"
  else
    url "https://github.com/choo121600/yk-nudge/releases/download/v0.1.1/yk-nudge-v0.1.1-linux-x86_64.tar.gz"
    sha256 "1430ceb6939d02081c976dbb62d4a859fc54390c7a4364a8a3c83fb20baef737"
  end

  def install
    bin.install "yk-nudge"
    bin.install "yk-nudge-overlay" if OS.mac?
    bin.install_symlink "yk-nudge" => "yk-nudge-sk-helper"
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
