---
name: 25d-story-video-studio
description: Produce vertical 9:16 (1080x1920, 30fps) 2.5D storytelling and product showcase promo videos in a locked style combining detailed real-world 3D WebGL/Three.js environments, expressive 2D illustrated characters, real downloaded app icons, ElevenLabs multi-character VO scripts with emotion tags, procedural BGM/SFX, and 1-click Windows render ZIP packages. Use whenever the user gives a short story premise, asks to make a 2.5D video, 2D character in a 3D world, TikTok/Reels promo animation, or wants to reuse their locked 2.5D story-to-catalog video workflow.
---
# 2.5D Story Video Studio

Turn a simple story premise and optional product catalog or brand logo into a complete, ready-to-render 2.5D vertical short-form video studio package (TikTok, Reels, Shorts) delivered as a single downloadable ZIP with 1-click Windows `.bat` scripts.

## When to Use

- The user shares a new story idea and wants a vertical 2.5D promo or storytelling video in this locked style.
- The user asks for 2D illustrated characters inside a real, detailed 3D world (office, home, cafe, campus, studio, etc.) with a product/price showcase at the end.
- The user wants ElevenLabs multi-character scripts with emotion/pause tags followed by automatic audio splicing, sync, and render-ready ZIP packaging.

## Locked Style and Creative Rules

Follow these defaults automatically so the user does not have to repeat them on every new video:

- **Format and Frame Rate:** Vertical `1080x1920` (9:16) at `30 fps`. Match total video duration naturally to the final combined voiceover (typically 30 to 45 seconds) instead of artificially speeding up natural speech.
- **True 2.5D Hybrid Visuals:** Build full solid 3D environments in Three.js WebGL with realistic shadows and lighting (never wireframe or flat line-only backgrounds). Render expressive 2D illustrated characters on high-res transparent HTML5 Canvas textures mounted on 3D planes positioned physically inside the 3D scene (e.g., behind a 3D desk/laptop and in front of a 3D chair), complete with blinking, animated hands, facial expressions, and lip-sync.
- **Real-World Natural Color Palette:** Match real-life daylight materials of the story setting (warm cream walls, natural oak wood, soft architectural gray, lush plants, sky blue outside windows). Keep scenes bright, inviting, and colorful rather than dark, reserving bold brand colors for floating UI cards, price tags, and the closing CTA.
- **Watertight 3D Architecture (Zero Holes or Gaps):** Always seal interiors completely with overlapping floor, walls, dropped ceiling, corner pillars, baseboards, and crown molding so no camera angle reveals empty space. Whenever ground or windows are visible, loop the outdoor ground plane far to the horizon, add a sky backdrop with drifting 3D clouds, and arrange exterior 3D buildings in staggered **zigzag** rows across a wide street so they add city depth without blocking windows or sunlight. Fill interiors richly with realistic 3D props (furniture, shelves, clocks, plants, devices, decor).
- **Real Downloaded Icons Only:** Never hand-draw brand or app icons in Canvas/SVG code. Always generate `fetch_assets.mjs` to download official high-res icons from the internet (e.g., Google high-res favicons `sz=256`, Icon Horse, and DuckDuckGo fallback mirrors) into `assets/` before rendering.
- **Contactless CTA by Default:** Do not display phone numbers or WhatsApp numbers on screen unless the user explicitly asks for them. Direct viewers to DM or chat the account directly (for example, "Chat Akun Ini Sekarang").
- **Deliver as ZIP, Never Dump Raw Code:** Do not paste long HTML or JavaScript source files into chat. Package every script, asset, and Windows `.bat` runner into one downloadable `.zip` archive.

## Two-Stage Production Workflow

### Stage 1: Story Treatment and ElevenLabs VO Scripts

When the user provides a new story premise (plus optional brand logo and product/price list):

1. Structure the story into a tight 5-beat arc:
   - Beat 1: Relatable everyday scene in a detailed 3D setting, interrupted by a sudden problem.
   - Beat 2: Character reacts with confusion, then remembers advice from a friend/advisor shown in a floating 3D memory frame.
   - Beat 3: Hero product UI card appears with real icon and price, immediately solving the problem on screen.
   - Beat 4: Elevated camera transition into a clean product showcase where additional product cards pop in right as each name is spoken.
   - Beat 5: Bright studio ending card featuring the brand logo, trust pills, pulsing CTA button, and the happy 2D character peeking in.
2. Write ready-to-copy **ElevenLabs scripts grouped as one continuous block per character** (for example, 1 block for the main character and 1 block for the advisor character). Never break one character's dialogue into many tiny separate files.
3. Include inline ElevenLabs emotion and pacing tags (`[rushed]`, `[short pause]`, `[long pause]`, `[confused]`, `[panicked]`, `[sighs]`, `[gasps]`, `[excited]`, `[impressed]`, `[relieved]`, `[laughs warmly]`, `[cheerfully]`, `[friendly]`) so the voice acting feels natural.
4. Keep the chat response concise: present the beat summary and the copy-paste character scripts, then wait for the user to upload their generated VO `.mp3` files before building the ZIP (unless they explicitly ask to generate the ZIP first).

### Stage 2: Audio Analysis, Exact Sync, and Full Studio ZIP

Once the user uploads their ElevenLabs VO audio files:

1. **Analyze Actual Audio Timings:** Inspect each uploaded MP3 file's exact duration and speech/pause envelope (in Python, parse MPEG frame headers and Layer III `global_gain` side info if `ffprobe` is unavailable in the sandbox) to locate natural split points, flashback insertion windows, and exact word-onset timestamps for every product mention.
2. **Centralize Timing in `timing.json`:** Store `fps`, `duration`, VO splice timestamps, and all visual/product/SFX cues in a single `timing.json` file read by `index.html`, `gen_sfx.mjs`, and `build_audio.mjs` so visual beats, SFX, and voiceover stay locked together and remain easy to fine-tune later.
3. **Build the Self-Contained Studio Package:** Package all of the following inside `<project-name>.zip` (including the user's uploaded logo and VO files inside `audio/` so nothing needs manual copying):
   - `index.html`: Deterministic Three.js 3D world + 2D character Canvas planes + crisp 2D UI overlay exposing `window.FILM_META`, `window.__READY__`, and `window.renderAt(t)`. Include a live browser preview player (Play/Pause + timeline scrubber) that automatically hides when `?render=1` is present.
   - `timing.json`: Single source of truth for duration, splice points, and visual/SFX cues.
   - `fetch_assets.mjs`: Downloads official brand/app icons from the internet into `assets/`.
   - `gen_sfx.mjs`: Zero-dependency Node.js synthesizer that generates a 44.1kHz 16-bit stereo `bgm_sfx.wav` matching `timing.json` (warm daylight BGM progression + scene SFX + whooshes + ascending UI pops + soft impact, soft-limited with `Math.tanh`).
   - `build_audio.mjs`: FFmpeg pipeline that trims and splices multi-character VO tracks cleanly with micro-fades, applies voice compression and `-14 LUFS` loudness normalization, ducks `bgm_sfx.wav` via `sidechaincompress` whenever characters speak, and muxes into `FINAL_VIDEO.mp4`.
   - `render.mjs` and `preview.mjs`: Built-in local HTTP server + Playwright headless Chromium renderer (`1080x1920`, WebGL enabled) outputting `frames/frame_0001.png`.
   - `package.json`, `README.txt`, and Windows 1-click batch runners: `preview.bat` (quick browser check), `render_all.bat` (install dependencies -> download icons -> generate BGM/SFX -> render frames -> stitch H.264 MP4 -> splice and mix VO -> output final MP4), and `remix_audio.bat` (fast audio re-mix after editing `timing.json`).
4. **Summarize Clearly:** Give the user the exact timestamp sync map and 3-step run instructions (`preview.bat` then `render_all.bat`).

## Quality Checks and Gotchas

Verify these before zipping every build to prevent visual and timing bugs:

- **9:16 Safe-Area 3D Projection Math:** On vertical `1080x1920` (narrow horizontal FOV), wide 3D objects easily clip off the right or left edge. Mathematically project the 4 corners of any floating 3D flashback/memory frame through the Scene 2 camera matrix to verify they stay within `x: [100, 980]` and `y: [160, 1720]`. Place flashback frames centered cleanly above the main character so both characters and the full speech bubble remain 100% readable.
- **Isolate Canvas `textAlign` in Pill Helpers:** Drawing a centered title right before a pill badge can leak `ctx.textAlign = "center"` and shift pill text off-center to the left. Always wrap `drawPill()` in `ctx.save()` and `ctx.restore()`, explicitly set `ctx.textAlign = "center"` and `ctx.textBaseline = "middle"` using `x + w / 2`, and measure paired pill widths dynamically so rows stay symmetrically centered.
- **Snappy On-Mention Product Timing:** Keep product card entrance animations fast (`0.20s` to `0.25s` using `easeOutBack`) and trigger each cue at the start of the spoken product name rather than the end, so cards never lag behind the voiceover.
- **Strict Determinism for Frame Capture:** Never use `Date.now()`, `performance.now()`, unseeded `Math.random()`, or CSS `@keyframes` inside `window.renderAt(t)`. Drive all motion, steam, clouds, lip-sync, and textures purely from `t` and a seeded PRNG (Mulberry32) so headless screenshots never flicker or drift.
- **Windows Batch Encoding:** Save `.bat` files with CRLF line endings and `chcp 65001 >nul`, and check for `node` and `ffmpeg` upfront with clear install instructions (`winget install Gyan.FFmpeg`).
