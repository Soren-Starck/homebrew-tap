# Soren-Starck/homebrew-tap

Homebrew tap for the Mac apps by [STARCK](https://starck.studio/apps), including
[SessionWatcher](https://www.sessionwatcher.com/), a menu bar monitor for Claude,
Codex and Cursor usage.

| App | What it does | Install |
|---|---|---|
| [SessionWatcher](https://www.sessionwatcher.com/) | Claude, Codex and Cursor usage in the menu bar | `brew install --cask sessionwatcher` |
| [Duly](https://starck.studio/duly) | Lets AI apps read and add to your Apple Calendar and Reminders | `brew install --cask duly` |
| [HappyNotch](https://starck.studio/happynotch) | Reminders, meetings and music in the notch | `brew install --cask happynotch` |
| [IconWright](https://starck.studio/iconwright) | Makes Liquid Glass app icons from a sentence or your old icon | `brew install --cask iconwright` |
| [LiveTide](https://starck.studio/livetide) | Calm moving scenes for your desktop | `brew install --cask livetide` |
| [MessageProof](https://starck.studio/messageproof) | Exports a Messages conversation as a numbered PDF | `brew install --cask messageproof` |
| [TurtleBar](https://turtlebar.app/) | Toggles Low Power Mode from the menu bar | `brew install --cask turtlebar` |

## Install

```sh
brew tap soren-starck/tap
brew trust soren-starck/tap        # Homebrew 6+ requires trusting third-party taps
brew install --cask sessionwatcher
```

> Homebrew 6 refuses to load casks from an untrusted third-party tap until you
> run `brew trust soren-starck/tap` (one time). Without it you'll see
> "Refusing to load cask … from untrusted tap." This step is not needed for
> casks in the official `homebrew-cask` repo.

After the one-time `brew tap` and `brew trust`, the short names work directly:

```sh
brew install --cask happynotch
brew upgrade --cask happynotch
```

A paid app asks for the licence key you got when you bought it on its page.

## Updating

Every app here updates itself through its built-in Sparkle updater, and you
can update it with Homebrew too. Both work, in any order, and always land on a
valid, current build. If Sparkle updated the app since your last `brew`
command, Homebrew's recorded version may lag briefly; it reconciles on the next
`brew upgrade`.

## Uninstall

```sh
brew uninstall --cask sessionwatcher        # remove the app
brew uninstall --zap --cask sessionwatcher  # also remove app data and preferences
```
