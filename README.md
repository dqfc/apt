Works on Ubuntu 22.04, Debian 12, Linux Mint 21 and newer, on 64-bit Intel or AMD.

## Add it

```bash
sudo wget -O /etc/apt/keyrings/dqfc.gpg https://dqfc.github.io/apt/dqfc.gpg
echo "deb [signed-by=/etc/apt/keyrings/dqfc.gpg arch=amd64] https://dqfc.github.io/apt stable main" | sudo tee /etc/apt/sources.list.d/dqfc.list
sudo apt update
```

## Packages

| Install | What it is |
|:--|:--|
| `sudo apt install micbogle` | [Micbogle](https://dqfc.github.io/micbogle/): use your phone as a microphone on your computer |
| `sudo apt install orchard` | [Orchard](https://dqfc.github.io/Orchard/): manage the music, movies and TV shows on a click-wheel iPod. Needs Ubuntu 24.04 or Debian 13 or newer |
| `sudo apt install lavendertracker` | [Lavender Tracker](https://dqfc.github.io/lavendertracker/): make music by filling in a grid, with a program that explains itself |
| `sudo apt install bro-app` | [Bro app](https://github.com/dqfc/bro-app): chat, voice and video calls, and screen sharing for a small group. Needs Ubuntu 24.04 or Debian 13 or newer |

## Remove it

```bash
sudo rm /etc/apt/sources.list.d/dqfc.list /etc/apt/keyrings/dqfc.gpg
```

## Adding an app

Don't add packages, lists or signatures by hand: the workflow makes them, and there can only be one
set for the whole repository.

1. Attach the app's `.deb` (`amd64` or `all`) to a GitHub release in its own public repository.
2. Add that repository, as `owner/name`, on a new line in
   [sources.txt](https://github.com/dqfc/apt/blob/main/sources.txt).
3. Add it to the table above.

Pushing `sources.txt` adds the package within a minute or two. After that, the
[workflow](https://github.com/dqfc/apt/blob/main/.github/workflows/update.yml) checks every hour for
new releases. To add one straight away, run the workflow from the Actions tab.
