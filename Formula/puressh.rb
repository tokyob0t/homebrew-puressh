class Puressh < Formula
  desc "Pure-Rust SSH implementation with an OpenSSH-compatible CLI"
  homepage "https://github.com/KarpelesLab/puressh"
  url "https://github.com/KarpelesLab/puressh/releases/download/v0.2.9/puressh_0.2.9.orig.tar.xz"
  sha256 "23c8a9769764ce7feb54130ab1696f1039a6034a9f9312be0feaa26be5eba4fe"
  license "MIT"
  head "https://github.com/KarpelesLab/puressh.git", branch: "master"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # puressh installs drop-in replacements for ssh, sshd, sftp, scp and
  # ssh-keygen. Linking them into HOMEBREW_PREFIX/bin would shadow the system
  # OpenSSH tools and the `openssh` formula, so the keg stays unlinked.
  keg_only "the binaries shadow the system OpenSSH tools"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".", features: %w[server agent])
  end

  def caveats
    <<~EOS
      puressh provides drop-in replacements for the OpenSSH tools, so it is
      keg-only to avoid shadowing the system ssh. Call it by full path:

        #{opt_bin}/ssh user@host

      or link it explicitly, accepting that it then takes precedence:

        brew link --overwrite --force puressh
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
