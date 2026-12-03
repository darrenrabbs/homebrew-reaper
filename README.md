# homebrew-reaper

Homebrew tap for [Mac Reaper](https://darrenrabbs.github.io/reaper/), a disk and memory
watchdog for macOS with a SwiftBar menu.

```
brew install python
brew install --cask swiftbar
brew install darrenrabbs/reaper/mac-reaper
mac-reaper setup
```

`mac-reaper setup` installs the background check, builds the Python version into
`~/.mac-reaper` and adds the SwiftBar menu. Run it again after `brew upgrade`.
