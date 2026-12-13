> **This is a fork of [reinesana/SAT0RU](https://github.com/reinesana/SAT0RU).** All credit for the original
> project, its particle techniques and design goes to its author. The original README follows the section below.

## What this fork adds

- **Virtual webcam mode.** Open `index.html?cam` to show your webcam full screen with the effects on top, and use it
  in Zoom / Meet / Discord through OBS Virtual Camera. `start-cam.bat` (Windows) starts a local server and launches
  OBS with webcam access enabled for Browser Sources.
- **Effects follow your hand** (Rasengan, Red, Hollow Purple) and scale with it.
- **More reliable gesture detection** (orientation independent, scaled to hand size, debounced).
- **New techniques and effects** (anime-inspired fan effects):

| Sign | Effect |
|---|---|
| ✊ Fist | Rasengan (swipe fast to throw it) |
| ✊ punched at the camera | Black Flash |
| ☝️ Index up | Red |
| ☝️ + ☝️ both hands | Blue + Red; touch the fingertips to fuse into Hollow Purple, push toward the camera to fire |
| 👌 Pinch, other fingers up | Hollow Purple |
| ✌️ Index + middle | Infinite Void (replaces your background, glowing eyes) |
| 🤝 Hands clasped | Malevolent Shrine (replaces your background, face markings) |
| ✊ + 1–4 fingers on the other hand | Shadow Clones (they copy your hand-held techniques) |
| 🤘 Index + pinky | Kamui: vanish into a vortex / reappear |
| Pinky only | Substitution: a log takes your place |
| ☝️ → ✌️ → ✊ within 2.5 s | Fire Release: fireball from your mouth |
| Blink twice quickly | Toggle Sharingan |

Hold a hand-held technique to charge it; release it while charged and it explodes.

**Debug:** `index.html?cam&debug` shows tracking values; keys `1`–`4` clones, `0` dismiss, `k` Kamui,
`l` Substitution, `b` Black Flash, `f` Fire Release, `s` Sharingan, `v`/`h`/`r` force Void/Shrine/Rasengan.
Add `&noface` to turn off face tracking on slower machines.

**Running it:** serve the folder over localhost (the browser only allows the webcam on localhost or https), e.g.
`python -m http.server 8000`, then open `http://127.0.0.1:8000/?cam`.

---

## Description
SAT0RU is a cursed technique visualizer based on the popular anime series, Jujutsu Kaisen 呪術廻戦. It combines the mediapipe library with three.js to recreate cursed techniques from Jujutsu Kaisen. Powered by Gemini 3.

![Demo GIF](https://github.com/user-attachments/assets/8ad2b871-02c0-4b97-95f3-34682e745be0)

## Features

This project utilizes particles to render volume-based cursed techniques:

* **Secret Technique: Hollow Purple**
    * **Visuals:** A chaotic singularity combining attraction and repulsion.
    * **Trigger:** "Pinch" gesture (Thumb + Index touching).
* **Domain Expansion: Infinite Void**
    * **Visuals:** A multi-layered celestial domain featuring a bright event horizon ring, a vertical stream of infinite information, and a deep cosmos background.
    * **Trigger:** "Cross" gesture (Index + Middle fingers crossed).
* **Cursed Technique Reversal: Red**
    * **Visuals:** A blinding white-hot core generating a violent, jagged sphere of repulsive force.
    * **Trigger:** Index finger pointing up.
* **Domain Expansion: Malevolent Shrine**
    * **Visuals:** A dark, ominous aura representing the King of Curses.
    * **Trigger:** Flat hand / Prayer gesture.

## Getting Started

### Prerequisites
You need a modern web browser (Chrome, Edge, Firefox) and a webcam.

### Installation
1.  **Clone the repo**
    ```bash
    git clone [https://github.com/reinesana/SAT0RU.git](https://github.com/reinesana/SAT0RU.git)
    cd SAT0RU
    ```

2.  **Run the project**
    **VS Code:** Install the "Live Server" extension, right-click `index.html`, and select "Open with Live Server".

## Note 

This project was built and powered by **Google Gemini 3**.
