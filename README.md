# Bismuth

The Omarchy mark, grown as a bismuth crystal.

A bismuth crystal grows in stepped square terraces that spiral inward, and its
skin oxidises into a thin film that turns straw gold, rose, violet, cobalt and
peacock as it thickens. The Omarchy mark is already a stepped square with an
open window in the middle, so Bismuth nests the mark inside its own window,
turns it a quarter each step, and lets the oxide colour every surface.

![Bismuth on Omarchy](preview.png)

![Hopper](images/hopper.webp)

| Oxide Line | Slab |
| --- | --- |
| ![Oxide Line](images/oxide-line.webp) | ![Slab](images/slab.webp) |

## What you get

- **Palette**: gunmetal with a violet cast (`#16131b`) and the five oxide
  colours as the terminal palette, with an orchid accent (`#e38bd6`).
- **Oxide border**: the focused window's border is the whole oxide spectrum.
- **Shell**: notifications, menus, the launcher, popups, polkit prompts and the
  lock screen are framed in the oxide spectrum; the chosen menu row is outlined
  in it too.
- **Backgrounds**: five, all 3840x2160, each with a seamless 4K loop:
  1. **Aurora**: two soft pools of rose and cobalt light behind a small mark
     filled with the oxide colours. Its loop lets the light drift.
  2. **Horizon**: one thin line of oxide light across the dark, with the mark
     above it. Its loop moves the colours along the line.
  3. **Oxide Line**: the mark as a single thin outline. Its intro draws the
     outline; its loop turns the colours around it.
  4. **Hopper**: the mark grown as a bismuth hopper crystal, each step a
     smaller mark turned 90 degrees, tempered gold, rose, violet and cobalt.
     Its intro tempers the metal; its loop drifts the oxide and a light sheen.
  5. **Slab**: the same crystal lying on a dark table in low light.

## Install

Clone it straight into your themes, drop the `.git` folder, and apply it:

```bash
git clone --depth 1 https://github.com/itscallssh/omarchy-bismuth-theme ~/.config/omarchy/themes/bismuth
rm -rf ~/.config/omarchy/themes/bismuth/.git
omarchy theme set bismuth
```

## Notes

- Appearance > Animations turns the background loops off.
- Omarchy pauses the background loops on battery by itself.

## License

MIT. See [LICENSE](LICENSE).
