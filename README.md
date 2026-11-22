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

## Note on keg-only

The formula ships OpenSSH-compatible binaries (`ssh`, `sshd`, `sftp`, `scp`,
`ssh-keygen`, `ssh-agent`, `ssh-add`, `ssh-keyscan`), so it is
`keg_only :provided_by_macos` and is **not** linked into `HOMEBREW_PREFIX/bin`.
Use the full path:

```sh
"$(brew --prefix puressh)/bin/ssh" user@host
```

Link it explicitly only if you accept that it takes precedence over the system
OpenSSH:

```sh
brew link --overwrite --force puressh
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
