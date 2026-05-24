# tools/

Umbrella-level scripts shared across products. Zero dependencies, just Node 24+.

## gen-image.mjs — OpenAI image generation

Generates images via `gpt-image-2`. Used for diagrams, hero illustrations, ad creative drafts, social pins.

**Setup (one time):**
```bash
cp .env.example .env.local
# Edit .env.local and paste your OpenAI API key
```

**Generate an image:**
```bash
node --env-file=.env.local tools/gen-image.mjs \
  --prompt "Clean black-line illustration on white background. Side view of a person kneeling on a low platform with their forearms and head on the floor, demonstrating a posture exercise. Minimal style, technical-diagram aesthetic, no text, no shading." \
  --out products/acid-reflux-ebook/product/assets/diagrams/step-1.png \
  --size 1024x1024 \
  --quality high
```

**Flags:**
- `--prompt "..."` or `--prompt-file path/to/prompt.txt`
- `--out path/to/image.png` (extension `.png`, `.jpeg`, or `.webp`)
- `--size` `1024x1024` (default) / `1536x1024` / `1024x1536` / `2048x2048`
- `--quality` `low` / `medium` / `high` (default) / `auto`
- `--n` number of variants (suffixed `-1`, `-2`, ...)
- `--background` `opaque` (default) / `auto` for transparency
- `--model` defaults to `gpt-image-2`
- `--dry-run` print the request and exit (free)

**Pricing reminder** (per image, gpt-image-2, 1024×1024):
- low: $0.006 — fine for rapid iteration on composition
- medium: $0.053
- high: $0.211 — final assets only

Iterate on `low` quality first to nail composition, then re-run the winning prompt at `high`.

Each run also writes a `.prompt.txt` sidecar next to the image for reproducibility.

**Prompt files** for repeatable assets live in `tools/prompts/`.

## PDF generation — not built yet

Two viable paths when we need it:

1. **Typst** (`brew install typst`) — modern scriptable typesetting, fast, beautiful default output. Best if the ebook is authored as a single document.
2. **HTML → PDF via Playwright/Puppeteer** — full CSS control, reuses web skills, great if the landing page and ebook share components.

Decision deferred until we have ebook content to render. My recommendation will be Typst for the first version (faster path to a polished PDF, no browser-headless dependency).
