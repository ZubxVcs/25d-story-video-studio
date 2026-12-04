# 2.5D Story Video Studio

An AI agent skill that turns a one-paragraph story premise into a complete, ready-to-render vertical short-form video: `1080x1920`, 9:16, 30 fps, built as a hybrid of solid Three.js 3D environments and expressive 2D illustrated Canvas characters.

Works in any agent that reads a `SKILL.md` file: Claude Code, Gemini-based assistants, Hermes, Cursor-style agents, or a plain chat window where you paste the file by hand.

## What you get

- **True 2.5D hybrid look.** Sunlit, fully modelled 3D rooms (office, home, cafe, campus, studio) with 2D illustrated characters mounted inside the scene on Canvas textures, complete with blinking, hand motion, facial expressions, and lip-sync.
- **Two-stage workflow.**
  1. Stage 1 turns a story premise plus a product list into a 5-beat arc and copy-paste ElevenLabs scripts with inline emotion and pacing tags.
  2. Stage 2 analyses your uploaded `.mp3` takes, locks every visual, SFX, and product cue into one `timing.json`, and emits a render-ready `.zip`.
- **No manual copying.** The generated package ships `fetch_assets.mjs`, `gen_sfx.mjs`, `build_audio.mjs` (FFmpeg sidechain ducking plus `-14 LUFS` loudness), a Playwright headless Chromium renderer, and one-click Windows `.bat` runners.
- **Deterministic frames.** All motion is driven by `window.renderAt(t)` with a seeded PRNG, so headless captures never flicker or drift.

## Install

```bash
git clone https://github.com/ZubxVcs/25d-story-video-studio.git
```

Then put the folder where your agent looks for skills:

- **Claude Code** — project `.claude/skills/25d-story-video-studio/`, or user `~/.claude/skills/25d-story-video-studio/`
- **Hermes** — `~/.hermes/skills/25d-story-video-studio/`
- **Gemini or any other assistant** — open `SKILL.md` and paste its contents into a custom skill, gem, or project instruction file

The agent picks it up on its own once the folder is in place, because the trigger description covers "2.5D video", "2D character in a 3D world", "short-form promo animation", and "story to catalog video".

## Prerequisites for local rendering

Only needed on the machine that renders the generated package, not on the machine that writes it:

- **Node.js 18+** — <https://nodejs.org/>
- **FFmpeg** — `winget install Gyan.FFmpeg` on Windows, `brew install ffmpeg` on macOS, `apt install ffmpeg` on Linux
- **Playwright Chromium** — installed automatically by `render_all.bat`

## Repository layout

```text
25d-story-video-studio/
├── SKILL.md            # Main skill definition and workflow instructions
├── README.md           # Documentation and installation guide
├── LICENSE             # MIT License
├── .gitignore          # Ignores frames/, assets/, *.mp4, *.wav, logs
└── push_to_github.bat  # Optional one-click Windows push helper
```

## How it runs

1. Give the agent a story premise, a brand logo, and optionally a product or price list.
2. It returns the 5-beat arc plus ElevenLabs scripts, one continuous block per character.
3. Generate the voiceover `.mp3` files and upload them back.
4. It analyses the real audio, writes `timing.json`, and hands you a `.zip`.
5. Unzip on Windows, run `preview.bat` to check the browser preview, then `render_all.bat` to produce `FINAL_VIDEO.mp4`.

## License

MIT License, see [`LICENSE`](./LICENSE) for details.
