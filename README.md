# Video Download Script (yt-dlp helper)

This repository contains a small set of scripts designed to download videos
(using `yt-dlp`) from a single link or from a list of links stored in a file.
It also optionally plays a short sound notification when downloads finish.

---

## tl;dr

- After first downloading the repository using git clone
- Run `sh init.sh` to install all dependencies
- If there are no problems with this there are two ways to run the shell script:
  1. Download a single link: `sh download.sh LINK`
  2. Download an multiple links: `sh download.sh FILE`
    - This file should have a different link on each line
    - New links can be added to the end of the list while the script is running
    - Do not delete links from the beginning of hte list while the script is running
  3. Since these files can sometimes take a long time to download the script will play `note.mp3` when the script has been completed so you know when you can use the file

---

## How to find the link you need

- In the case of YouTube the link to the page is sufficient
- In the case of FencingTV.com this is slightly more complicated:
  1. Go to the page that has the video you want to download
  2. Turn on Dev Tools (on Chrome you do this by pressing F12)
  3. Go to the network tab and enter '.m3u8' into the search bar
  4. This will create a few entries under the 'Name' tab
  5. Some will say rendition, some will have a series of random numbers and letters
  6. Click on the entry with random numbers and letters
  7. On the right side of the Dev Tools you should now see a 'Request URL' in the 'Headers' tab. This is the link you want the script to download

---

## Files

- `init.sh`  
  One-time setup script. Installs all required dependencies.

- `download.sh`  
  Main script. Downloads videos using `yt-dlp`, with randomized breaks
  between downloads when processing a file.

- `PlaySound.py`  
  Plays a short notification sound when downloads complete.

- `note.mp3`  
  Audio file used by `PlaySound.py`.

---

## Requirements

The setup script will install everything automatically:

- `yt-dlp`
- `ffmpeg`
- `python3`
- `pip`
- Python package: `pygame`

Supported platforms:
- macOS (via Homebrew)
- Debian / Ubuntu Linux (via apt)

---

## Setup

1. Make the setup script executable:
   ```bash
   chmod +x init.sh
