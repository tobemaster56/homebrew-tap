# tobemaster56/homebrew-tap

Personal Homebrew tap for [@tobemaster56](https://github.com/tobemaster56)'s macOS apps.

## Usage

```bash
brew tap tobemaster56/tap
brew install --cask tobemaster56/tap/app-clone
```

Or, in one shot:

```bash
brew install --cask tobemaster56/tap/app-clone
```

## Casks

| Cask | Description | Source |
|------|-------------|--------|
| [`app-clone`](Casks/app-clone.rb) | Clone any macOS app so multiple copies can run side-by-side. | [tobemaster56/app-clone](https://github.com/tobemaster56/app-clone) |
| [`unquarantine`](Casks/unquarantine.rb) | Menu bar utility to detect Gatekeeper blocks and unquarantine apps. | [tobemaster56/unquarantine](https://github.com/tobemaster56/unquarantine) |

## Notes

All apps in this tap are signed ad-hoc (no Apple Developer certificate). On first launch, macOS may show a Gatekeeper warning. You can right-click the app and choose **Open**, or run:

```bash
xattr -cr "/Applications/App Clone.app"
```

## License

Each cask points at a separate upstream project; see the linked source repository for licensing terms.
