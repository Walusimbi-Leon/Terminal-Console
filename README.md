<p align="center">
  <img src="res/terminal-console-icon.png" alt="Terminal Console Icon" width="128" height="128" />
</p>

<h1 align="center">Terminal Console</h1>

<p align="center">
  A fast, modern, GPU-accelerated tabbed terminal and command-line console application for Windows 10 and Windows 11.
</p>

<p align="center">
  <a href="https://github.com/Walusimbi-Leon/Terminal-Console/releases/latest"><strong>Download Latest Windows Installer (.exe)</strong></a> &bull;
  <a href="https://donate-to-sgss.pages.dev/"><strong>Donate / Support SGSS</strong></a> &bull;
  <a href="https://discord.gg/sRdgEJmDwp"><strong>Join Discord</strong></a>
</p>

---

## Overview

**Terminal Console** brings multiple command-line environments together in a single, responsive desktop window. Run Command Prompt, PowerShell, Git Bash, SSH sessions, WSL distributions, and custom developer shells side-by-side with tabs, split panes, rich Unicode/emoji text rendering, custom shaders, and deep keyboard customization.

## Key Features

- **Multiple Tabs & Split Panes:** Open as many shells as you need in tabs, or split any tab horizontally and vertically to monitor builds, logs, and servers simultaneously.
- **GPU-Accelerated Text Rendering:** Smooth DirectX-based rendering engine supporting ligatures, full UTF-8/Unicode, box drawing characters, and emoji.
- **Command Palette:** Press `Ctrl+Shift+P` to quickly search and invoke actions, open profiles, split panes, or switch color schemes.
- **Profiles for Every Shell:** Preconfigure starting directories, icons, fonts, environment variables, elevated launch options, and custom shell executables.
- **Rich Appearance & Themes:** Customize color schemes, background opacity, Acrylic/Mica translucency, cursor styles, fonts, and optional HLSL pixel shaders.
- **Full Keyboard Control:** Remap shortcuts and create custom chorded key bindings for rapid terminal navigation.
- **Search & Quick Selection:** Fast regex/substring scrollback search (`Ctrl+Shift+F`), smart double-click word selection, hyperlink clicking, and copy-on-select.
- **Quake Mode & Focus Mode:** Summon a dropdown console anywhere on screen or switch into distraction-free chrome-less mode.
- **Portable Settings Support:** Runs cleanly in portable mode storing settings alongside the installation with zero forced cloud login.
- **ConPTY Console Host:** Bundles the full modern console host engine (`OpenConsole.exe`) and launcher shim (`wt.exe`).

## Basic Usage

1. Download and run the signed installer (`Terminal-Console-Version-*.exe`) from the [Releases](https://github.com/Walusimbi-Leon/Terminal-Console/releases) page.
2. Launch **Terminal Console** from the Start Menu or desktop shortcut.
3. Click the **`+`** button or press `Ctrl+Shift+T` to open new tabs, or use `Alt+Shift++` / `Alt+Shift+-` to split panes.
4. Press `Ctrl+,` to open **Settings** and customize profiles, color schemes, fonts, and shortcuts.
5. Press `Ctrl+Shift+P` anytime to open the **Command Palette**.

## Building from Source

### Prerequisites
- Windows 10 (19041+) or Windows 11 (x64)
- Visual Studio 2022/2026 with C++ Desktop Development, Windows 11 SDK, and UWP/WinUI tools
- NuGet CLI & vcpkg
- Inno Setup 6 (for building the `.exe` installer)

### Build Steps
```powershell
msbuild OpenConsole.slnx /p:Platform=x64 /p:Configuration=Release /p:WindowsTerminalOfficialBuild=true /m /t:Restore
nuget restore dep/nuget/packages.config
msbuild OpenConsole.slnx /p:Platform=x64 /p:Configuration=Release /p:WindowsTerminalOfficialBuild=true /p:WindowsTerminalBranding=Release /p:OpenConsoleBuildUnsignedPackage=true /m
```

Automated signed Windows x64 builds and GitHub Releases are produced by the single workflow in `.github/workflows/build-release-exe.yml` using the repository's permanent release signing certificate stored in encrypted GitHub Actions secrets.

## Connect & Support SGSS

- **Donate / Support Developer:** https://donate-to-sgss.pages.dev/
- **Amazon Author Page:** https://www.amazon.com/author/walusimbileon
- **GitHub:** https://www.github.com/Walusimbi-Leon
- **LinkedIn:** https://www.linkedin.com/in/walusimbileon
- **SGSS on LinkedIn:** https://www.linkedin.com/company/sgss-org
- **Join the community on Discord:** https://discord.gg/sRdgEJmDwp
- **Email:** walusimbileon2@gmail.com

## License

Terminal Console is distributed under the **MIT License**. See the [LICENSE](LICENSE) and [NOTICE.md](NOTICE.md) files for details.
