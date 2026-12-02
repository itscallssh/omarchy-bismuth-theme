# Bismuth

The Omarchy mark, grown as a bismuth crystal.

A bismuth crystal grows in stepped square terraces that spiral inward, and its
skin oxidises into a thin film that turns straw gold, rose, violet, cobalt and
peacock as it thickens. The Omarchy mark is already a stepped square with an
open window in the middle, so Bismuth nests the mark inside its own window,
turns it a quarter each step, and lets the oxide colour every surface.

![Bismuth on Omarchy](preview.png)

![Aurora](backgrounds/1-aurora.jpg)

| Horizon | Oxide Line |
| --- | --- |
| ![Horizon](backgrounds/2-horizon.jpg) | ![Oxide Line](backgrounds/3-oxide-line.jpg) |
| **Hopper** | **Slab** |
| ![Hopper](backgrounds/4-hopper.jpg) | ![Slab](backgrounds/5-slab.jpg) |

## What you get

- **Palette**: gunmetal with a violet cast (`#16131b`) and the five oxide
  colours as the terminal palette, with an orchid accent (`#e38bd6`).
- **Oxide border**: the focused window's border is the whole oxide spectrum and
  turns slowly around the window, once every ten seconds. A faint halo of the
  same colours turns with it outside the window, and a thin sheen inside.
- **Crystal-growth motion**: windows open with a quick rise that settles, close
  with a short fall, and workspaces slide with a soft fade.
- **Shell**: notifications, menus, the launcher, popups, polkit prompts and the
  lock screen are framed in the oxide spectrum; the chosen menu row is outlined
  in it too.
- **Backgrounds**: five, all 3840x2160, each with a seamless 4K loop:
  1. **Aurora**: two soft pools of rose and cobalt light behind a small mark
     filled with the oxide colours. Its loop lets the light drift.
  2. **Horizon**: one thin line of oxide light across the dark, with the mark
     above it. Its loop moves the colours along the line.
  3. **Oxide Line**: the mark as a single thin outline. Its intro draws the
     outline; its loop turns the colours around it, like the window border.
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

The turning border, halo, sheen and window motion live in `hyprland.lua`.
Omarchy drops a theme's Lua when the theme is installed with
`omarchy theme install <git url>` (anything cloned with a `.git` folder), so
install it as above, without the `.git` folder. Installed from git, Bismuth still has its
palette, its oxide gradient borders and shell, and its backgrounds, but the
border stands still.

## Notes

- Appearance > Animations turns every animation here off, the turning border
  included.
- The turning border, halo and the background loops keep the GPU drawing.
  Omarchy pauses the background loops on battery by itself; the border keeps
  turning. If you want it still on a laptop, turn animations off.
- Needs Hyprland 0.57 or newer for the inner sheen (`decoration.glow`) and the
  turning halo.

## License

MIT. See [LICENSE](LICENSE).
