# 3D demo home

A home you can walk through in 360°, made from a floor plan. This folder is the whole website: nothing to install, no accounts, no other files needed.

## Open it on your computer

1. Press the green **Code** button on GitHub, then **Download ZIP**.
2. Right-click the ZIP and choose **Extract All**.
3. Open the extracted folder and double-click **start.bat**. The demo opens in your browser at `http://localhost:8720`.

Keep the black window open while you look. Close it to stop. If Windows shows a blue "Windows protected your PC" box, press **More info**, then **Run anyway**.

On a Mac or Linux, open a terminal in the folder, run `python3 -m http.server 8720`, then open `http://localhost:8720`.

Opening `index.html` by double-clicking it doesn't work: browsers don't let a 3D page load its files that way.

## Put it online

Upload the whole folder to any host for plain websites: Cloudflare, Netlify, GitHub Pages or ordinary web hosting. There's nothing to build. `index.html` is the page that opens.

`robots.txt` and a line in `index.html` and `unbranded.html` (`noindex, nofollow`) ask Google not to list the demo. Remove them if you want it found.

## What's in it

| File | What it is |
|---|---|
| `index.html` | The tour, with the contact button |
| `unbranded.html` | The same tour without contact details, for an MLS listing |
| `tour.json`, `tour-unbranded.json` | Names, room sizes, contact details and captions for each page |
| `home.mesh`, `home/`, `top.jpg` | The 3D home and its pictures |
| `plan.svg`, `places/`, `photos/` | The floor plan, room pictures and photo gallery |
| `voice/`, `film.mp4`, `film.vtt` | The AI voice guide, and the walkthrough film with captions |
| `assets/`, `standalone.js` | The program that shows the tour |
| `licences.txt` | Licenses of the 3D library and the font. Keep this file with the site |
| `start.bat`, `serve.ps1` | Only for opening it on a Windows computer |

The tour uses the medium-sharp pictures so it runs well on ordinary laptops. On a strong computer, add `?sharp` to the address for the sharpest ones.

The pictures are computer-generated. The home is a sample and isn't for sale.
