# Puressh Tap

Homebrew formulae for [puressh](https://github.com/KarpelesLab/puressh), a
pure-Rust SSH implementation (client, server and CLI suite) built on
[`purecrypto`](https://crates.io/crates/purecrypto).

## Install

```sh
brew install tokyob0t/puressh/puressh
```

Or tap first, then install:

```sh
brew tap tokyob0t/puressh
brew install puressh
```

In a `Brewfile`:

```ruby
tap "tokyob0t/puressh"
brew "puressh"
```

This is an unofficial tap, so Homebrew asks for explicit trust. Trusting the
formula alone is enough:

```sh
brew trust --formula tokyob0t/puressh/puressh
```

## OpenSSH override

The formula installs OpenSSH-compatible binaries (`ssh`, `sshd`, `sftp`,
`scp`, `ssh-keygen`, `ssh-agent`, `ssh-add`, `ssh-keyscan`) and links them like
any other package. With the standard Homebrew `PATH` they take precedence over
the system tools:

```sh
which ssh   # /opt/homebrew/bin/ssh
ssh -V      # puressh_0.2.9 (pure-Rust SSH, OpenSSH-compatible)
```

The system OpenSSH is untouched. Call it explicitly, or stop the override:

```sh
/usr/bin/ssh user@host
# or
brew unlink puressh
```

`openssh` cannot be installed alongside this formula: both provide `bin/ssh`.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
