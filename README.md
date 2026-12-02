# Homebrew tap for mThinLinc

mThinLinc is an Apple Silicon native ThinLinc client for macOS.

## Install

```sh
brew install --cask ornlneutronimaging/mthinlinc/mthinlinc
```

## Update

```sh
brew update
brew upgrade --cask ornlneutronimaging/mthinlinc/mthinlinc
```

## Uninstall

```sh
brew uninstall --cask ornlneutronimaging/mthinlinc/mthinlinc
brew untap ornlneutronimaging/mthinlinc
```

Add `--zap` to the uninstall to also remove saved servers and settings.
Saved passwords stay in the login keychain under "app.mthinlinc.ssh".

## Requirements

- macOS 14 Sonoma or later
- Apple Silicon

## Releases and defects

Each release is listed under Releases with what changed. Report a
defect under Issues with the version from mThinLinc → About and the
report from the Connection Log window's Save Report… button.
