# Ash Homebrew Tap

Homebrew Casks and landing pages for Ash's native macOS apps at [tap.itsash.in](https://tap.itsash.in/).

## Usage

```bash
# Add the tap (once)
brew tap its-ash/tap
# Trust the tap (once, for unsigned casks)
brew trust its-ash/tap

# Install Widgets + exempt from Gatekeeper
brew install --cask widgets
xattr -cr /Applications/Widgets.app

# Install xsh (app + CLI) + exempt from Gatekeeper
brew install --cask xsh
xattr -cr /Applications/xsh.app

# Install Nodio + exempt from Gatekeeper
brew install --cask nodio
xattr -cr /Applications/Nodio.app

# Install Cleaner + exempt from Gatekeeper
brew install --cask cleaner
xattr -cr /Applications/Cleaner.app

# Install Recovra + exempt from Gatekeeper
brew install --cask recovra
xattr -cr /Applications/Recovra.app

# Install FaceShift (app + faceshift-cli) + exempt from Gatekeeper
brew install --cask faceshift
xattr -cr /Applications/FaceShift.app
```

### FaceShift in Chrome, Meet, Zoom &amp; Teams

1. Open **FaceShift**, pick a source face photo, and click **Start Camera** (keep **Syphon** enabled).
2. In **OBS Studio**, add a **Syphon Client** source and select **FaceShift Live**.
3. Click **Start Virtual Camera** in OBS Studio, then choose **OBS Virtual Camera** in Chrome, Meet, Zoom, or Teams.

## Available Casks

| Cask | Page | Description |
| --- | --- | --- |
| [widgets](Casks/widgets.rb) | [tap.itsash.in/widgets](https://tap.itsash.in/widgets/) | Rainbow Bento desktop widgets, AI sticky notes, local AI router & tools |
| [xsh](Casks/xsh.rb) | [tap.itsash.in/xsh](https://tap.itsash.in/xsh/) | AI-native terminal app and shell for macOS (Swift + Rust) |
| [nodio](Casks/nodio.rb) | [tap.itsash.in/nodio](https://tap.itsash.in/nodio/) | On-device Whisper voice to text for Mac |
| [cleaner](Casks/cleaner.rb) | [tap.itsash.in/cleaner](https://tap.itsash.in/cleaner/) | Find and delete build artifacts, dependency folders, and caches |
| [recovra](Casks/recovra.rb) | [tap.itsash.in/recovra](https://tap.itsash.in/recovra/) | Read-only Android ADB forensic recovery, signature inspection, and media triage |
| [faceshift](Casks/faceshift.rb) | [tap.itsash.in/faceshift](https://tap.itsash.in/faceshift/) | On-device real-time webcam &amp; multi-face video face swapping with Metal, Syphon, and CoreML |

## Updating a Cask

```bash
scripts/release.sh widgets 2.0.0
brew style Casks/widgets.rb
brew audit --cask widgets
brew install --cask widgets
```
