# gustaferiksson/homebrew-tap

A [Homebrew](https://brew.sh) tap for my macOS apps.

## Spaces

A menu bar app for instant Space switching and window snapping.
([source](https://github.com/gustaferiksson/spaces))

```sh
brew install --cask gustaferiksson/tap/spaces
```

The cask is updated automatically by the release workflow in the spaces repo on
every tagged release.

## anc

Switch AirPods noise control from the terminal.
([source](https://github.com/gustaferiksson/anc))

```sh
brew install gustaferiksson/tap/anc
```

Built from source. Bump `url` and `sha256` in `Formula/anc.rb` by hand on each
tagged release.

## Berth Server

Runs Claude Code, Codex and Antigravity sessions on a headless Mac, for Berth Remote and
Berth on your other Macs. ([source](https://github.com/gustaferiksson/berth))

```sh
brew install gustaferiksson/tap/berth-server
berth-server setup
```

Installs the same release as the Berth cask. The formula reads its version and
`sha256` from `Casks/berth.rb`, so there is nothing to bump.

## MiniDisplay

A virtual display in any resolution for headless Macs.
([source](https://github.com/gustaferiksson/minidisplay))

```sh
brew install gustaferiksson/tap/minidisplay
brew services start minidisplay
```

Built from source. The formula is updated automatically by the release workflow in
the MiniDisplay repo on every tagged release.

## Amped

A tiny native menu bar app that keeps your Mac awake — even with the lid closed.
([source](https://github.com/gustaferiksson/amped))

```sh
brew install --cask gustaferiksson/tap/amped
```

The cask is updated automatically by the release workflow in the Amped repo on
every tagged release.

## MonoText

TextEdit without the rich text — a document-based plain-text editor with a
multi-cursor editor. ([source](https://github.com/gustaferiksson/monotext))

```sh
brew install --cask gustaferiksson/tap/monotext
```

The cask is updated automatically by the release workflow in the MonoText repo
on every tagged release.

## Caliper

Measure real-world distances on images and PDFs — Preview, but with a ruler.
([source](https://github.com/gustaferiksson/caliper))

```sh
brew install --cask gustaferiksson/tap/caliper
```

The cask is updated automatically by the release workflow in the Caliper repo
on every tagged release.

## Tidy

A menu bar inbox for your GitHub notifications: pull requests, issues and
security alerts, with read, done and quick-look previews.
([source](https://github.com/gustaferiksson/tidy))

```sh
brew install --cask gustaferiksson/tap/tidy
```

The cask is updated automatically by the release workflow in the Tidy repo on
every tagged release. Tidy also updates itself.

## Rinse

A menu bar app that clears formatting from the text you copy, so it pastes as
plain text. ([source](https://github.com/gustaferiksson/rinse))

```sh
brew install --cask gustaferiksson/tap/rinse
```

The cask is updated automatically by the release workflow in the Rinse repo on
every tagged release. Rinse also updates itself.

## Haptic

A menu bar app and `haptic` CLI that play haptics on the MX Master 4 (through
Logi Options+) and the Force Touch trackpad, from triggers, Shortcuts or scripts.
([source](https://github.com/gustaferiksson/haptic))

```sh
brew install --cask gustaferiksson/tap/haptic
```

The cask is updated automatically by the release workflow in the Haptic repo on
every tagged release. Haptic also updates itself.

## Tailcontrol

A Control Center toggle that connects and disconnects Tailscale.
([source](https://github.com/gustaferiksson/tailcontrol))

```sh
brew install --cask gustaferiksson/tap/tailcontrol
```

The cask is updated automatically by the release workflow in the Tailcontrol
repo on every tagged release. Tailcontrol also updates itself.

## Ledge

A temporary shelf for files, in the notch and beside the Dock.
([source](https://github.com/gustaferiksson/ledge))

```sh
brew install --cask gustaferiksson/tap/ledge
```

The cask is updated automatically by the release workflow in the Ledge repo on
every tagged release. Ledge also updates itself.

## Fleet

Monitor and control your servers. The Mac version of the iPhone app, for servers
that run the fleet agent. ([source](https://github.com/gustaferiksson/fleet))

```sh
brew install --cask gustaferiksson/tap/fleet
```

Releases are built on my Mac. `scripts/release.sh` in the Fleet repo prints the
`brew bump-cask-pr` command that updates the cask.
