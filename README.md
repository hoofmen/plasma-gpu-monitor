# Plasma GPU Monitor

A small GPU monitor widget for KDE Plasma 6, styled to sit alongside the
built-in System Monitor widgets.

| Dark theme | Light theme |
|:---:|:---:|
| <img src="docs/gpu-monitor-dark.png" width="220" alt="GPU Monitor on a dark theme"> | <img src="docs/gpu-monitor-bright.png" width="220" alt="GPU Monitor on a light theme"> |

## Features

- GPU and VRAM usage rings, side by side
- VRAM used / total
- GPU temperature
- GPU power draw
- GPU selection for systems with more than one GPU
- Follows your Plasma color scheme

## Requirements

- KDE Plasma 6
- KDE's system stats service (`ksystemstats`), which ships with Plasma

The widget reads the same GPU sensors as Plasma's System Monitor, so it
works with any GPU that System Monitor can show. Readings your GPU doesn't
provide show as "-". Tested on a single AMD GPU (Radeon RX 9070 XT).

## Installation

### From the KDE Store

Right-click the desktop → **Add or Manage Widgets…** → **Get New Widgets…**
→ **Download New Plasma Widgets**, then search for **GPU Monitor** and
install it.

It's also on the web at
[store.kde.org/p/2382982](https://store.kde.org/p/2382982/).

### From a release

Download the latest `.plasmoid` file from the
[Releases page](https://github.com/hoofmen/plasma-gpu-monitor/releases/latest)
and install it:

```bash
kpackagetool6 -t Plasma/Applet -i plasma-gpu-monitor-<version>.plasmoid
```

Then right-click the desktop → **Add or Manage Widgets…** → search for
**GPU Monitor**.

To upgrade to a newer release, use `-u` instead of `-i` and restart Plasma
so the running widget picks up the change:

```bash
kpackagetool6 -t Plasma/Applet -u plasma-gpu-monitor-<version>.plasmoid
systemctl --user restart plasma-plasmashell
```

### From source

```bash
git clone https://github.com/hoofmen/plasma-gpu-monitor.git
cd plasma-gpu-monitor
kpackagetool6 -t Plasma/Applet -i package
```

Then right-click the desktop → **Add or Manage Widgets…** → search for
**GPU Monitor**.

To update after pulling changes:

```bash
kpackagetool6 -t Plasma/Applet -u package
```

## Configuration

Right-click the widget → **Configure GPU Monitor…** to choose which GPU
to monitor.

## Development

Run the widget in a window without installing it:

```bash
plasmoidviewer -a package
```

Lint and test:

```bash
qmllint package/contents/ui/*.qml
qmltestrunner -input tests
```

`plasmoidviewer` is part of the `plasma-sdk` package; `qmllint` and
`qmltestrunner` ship with Qt 6 (on Arch-based systems in
`/usr/lib/qt6/bin`).

### Building a release

A `.plasmoid` is a zip of the contents of `package/`, with
`metadata.json` at the root of the archive. Bump `Version` in
`package/metadata.json`, then build it:

```bash
bsdtar --format zip -cf plasma-gpu-monitor-<version>.plasmoid -C package metadata.json contents
```

Install the built file with `kpackagetool6 -u` (see above) to check it
before publishing.

## License

GPL-2.0-or-later. See [LICENSE](LICENSE).