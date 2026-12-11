class Puressh < Formula
  desc "Pure-Rust SSH implementation with an OpenSSH-compatible CLI"
  homepage "https://github.com/KarpelesLab/puressh"
  url "https://github.com/KarpelesLab/puressh/releases/download/v0.2.10/puressh_0.2.10.orig.tar.xz"
  sha256 "11196ae77adfbe4b1ab8526eb5973aa5f777bb832eab4790c84d13f2e073ee8d"
  license "MIT"
  head "https://github.com/KarpelesLab/puressh.git", branch: "master"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "rust" => :build

  # puressh ships drop-in replacements for ssh, sshd, sftp, scp and
  # ssh-keygen, so it cannot share HOMEBREW_PREFIX with OpenSSH's formula.
  conflicts_with "openssh", because: "both install ssh binaries"

  def install
    system "cargo", "install", *std_cargo_args(path: ".", features: %w[server agent])
  end

  def caveats
    <<~EOS
      puressh installs OpenSSH-compatible binaries, so ssh, scp, sftp,
      ssh-keygen, ssh-add, ssh-agent, ssh-keyscan and sshd now resolve to
      puressh through #{HOMEBREW_PREFIX}/bin.

      The system OpenSSH remains untouched: call /usr/bin/ssh explicitly if
      puressh gets in the way, or stop overriding it with:

        brew unlink puressh
    EOS
  end

  test do
    assert_match "puressh_#{version}", shell_output("#{bin}/ssh -V 2>&1")
    assert_match "puressh sshd #{version}", shell_output("#{bin}/sshd -V 2>&1")
    assert_match "mlkem768x25519-sha256", shell_output("#{bin}/ssh -Q kex")

    # Key generation exercises the pure-Rust crypto and key serialisation:
    # the derived public key must match the one written at generation time.
    system bin/"ssh-keygen", "-q", "-t", "ed25519", "-N", "", "-C", "homebrew", "-f", "id_ed25519"
    pubkey = (testpath/"id_ed25519.pub").read
    assert_match(/\Assh-ed25519 AAAA/, pubkey)

    derived = shell_output("#{bin}/ssh-keygen -y -f #{testpath}/id_ed25519")
    assert_equal pubkey.split[1], derived.split[1]
    assert_match "ED25519", shell_output("#{bin}/ssh-keygen -l -f #{testpath}/id_ed25519.pub")
  end
end
