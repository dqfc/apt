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

## Remove it

```bash
sudo rm /etc/apt/sources.list.d/dqfc.list /etc/apt/keyrings/dqfc.gpg
```

## How it works

Every hour, a [workflow](https://github.com/dqfc/apt/blob/main/.github/workflows/update.yml) adds the
`.deb` files from the latest release of each repository in
[sources.txt](https://github.com/dqfc/apt/blob/main/sources.txt), and signs the package list with the
`APT_SIGNING_KEY` secret. To add a release straight away, run the workflow from the Actions tab.
