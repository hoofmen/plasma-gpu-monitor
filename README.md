# Plasma GPU Monitor

A small GPU monitor widget for KDE Plasma 6, styled to sit alongside the
built-in System Monitor widgets.

| Dark theme | Light theme |
|:---:|:---:|
| <img src="docs/gpu-monitor-dark.png" width="220" alt="GPU Monitor on a dark theme"> | <img src="docs/gpu-monitor-bright.png" width="220" alt="GPU Monitor on a light theme"> |

## Features

- GPU usage ring
- VRAM usage bar with used / total
- GPU temperature
- GPU selection for systems with more than one GPU
- Follows your Plasma color scheme

## Requirements

- KDE Plasma 6
- KDE's system stats service (`ksystemstats`), which ships with Plasma

The widget reads the same GPU sensors as Plasma's System Monitor, so it
works with any GPU that System Monitor can show. Tested on a single AMD
GPU (Radeon RX 9070 XT).

## Installation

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

## License

GPL-2.0-or-later. See [LICENSE](LICENSE).