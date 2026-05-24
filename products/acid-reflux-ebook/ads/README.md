# Ad Creative — `acid-reflux-ebook`

Three hook angles to test on Meta first, 4–6 variants each, $50–$100/day per ad set, 3–5 days.

| Angle | File | One-line hook |
|---|---|---|
| Personal-story | [`hook-1-nightly-routine.md`](./hook-1-nightly-routine.md) | *"The nightly routine that quieted my reflux"* |
| Pain / identity | [`hook-2-five-years-of-tums.md`](./hook-2-five-years-of-tums.md) | *"What I wish I'd known before 5 years of Tums"* |
| Curiosity / list | [`hook-3-foods-i-cut.md`](./hook-3-foods-i-cut.md) | *"Foods I stopped eating (and the surprising ones I added back)"* |

## Naming convention (matters — the cron parses these)

Ad name format in Meta Ads Manager:
```
ARE_<angle>_<format>_<v###>
```
- `ARE` = product code (Acid Reflux Ebook)
- `<angle>` = `nightly` | `tums` | `foods`
- `<format>` = `static` | `carousel` | `video`
- `<v###>` = creative version, e.g. `v001`

Example: `ARE_nightly_video_v003`.

The cron groups creatives by `<angle>` to compute "angle CTR" and decide when an angle has been exhausted.

## Compliance gate

**Before any creative is uploaded:**
- [ ] Run it past the banned-word list in [`../COMPLIANCE.md`](../COMPLIANCE.md)
- [ ] No "cure / treat / heal / guaranteed / research-backed" anywhere
- [ ] No before/after imagery
- [ ] Lifestyle / personal framing only
- [ ] If video: first 1.5 seconds carry the hook (CTR comes from the opener)
- [ ] If static: 5-word headline does 80% of the work
