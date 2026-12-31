# Homebrew tap for Pengki

[Pengki](https://github.com/JaviLorbada/pengki) shows how much space the caches
of your developer tools take up, and cleans only what you mark. This tap installs
it with [Homebrew](https://brew.sh). It needs macOS 26 on a Mac with Apple silicon.

## Install

```bash
brew install --cask javilorbada/tap/pengki
```

This installs the app, and `pengki`, the command line tool that the app carries.

If you downloaded Pengki before, it is already in Applications, and Homebrew stops.
Add `--adopt`, and Homebrew uses the app that is there:

```bash
brew install --cask --adopt javilorbada/tap/pengki
```

## Update

The app updates itself, and the tool updates with it. You can also quit Pengki and
update it with Homebrew:

```bash
brew update
brew upgrade --cask pengki
```

## Remove

1. If you installed the tool or the skill in Settings > Command Line, remove them
   there. Homebrew doesn't know about those links.
2. Quit Pengki.
3. Remove the app and the tool:

   ```bash
   brew uninstall --cask pengki
   ```

Your settings stay. To move them to the Trash too, with the last scan and the
record of what you cleaned, add `--zap`.

## Questions

**Do I need Install in Settings > Command Line?** No. Homebrew already links the
tool. If you have both links, both start the tool in the same app.

**Is there a formula with only the tool?** No. The tool is also a zip on the
[download page](https://github.com/JaviLorbada/pengki/releases/latest).

**Something is wrong.** [Open an issue](https://github.com/JaviLorbada/pengki/issues)
in Pengki's repository.

## License

MIT. See [LICENSE](LICENSE).
