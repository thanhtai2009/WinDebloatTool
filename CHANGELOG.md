# Changelog

All notable changes to this project are documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project follows
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## 1.2.4 — 2026-12-13

### Fixed
- `ConvertTo-W11Json`: replaced invalid `[short]` type check with `[int16]` to prevent runtime `TypeNotFound` errors on Windows PowerShell.
- `Get-MsMirrorCandidates`: prioritized `consumer` editions before `business` editions when matching the same release.
- `Merge-MsLatestCatalog`: safely initialized missing `NoteProperty` fields on catalog entries.
- `tests/Test-Offline.ps1` and `tests/Test-LatestIso.ps1`: added UTF-8 BOM and removed PowerShell 6+ `-AsHashtable` so the test suite passes on Windows PowerShell 5.1.

### Added
- `tests/Run-AllTests.ps1`: unified test runner for all test suites.
- `tools/Build-Release.ps1`: clean release ZIP packager excluding logs, settings, and runtime artifacts.

## 1.2.3 — 2026-11-15

### Fixed
- Work-folder cleanup now requires a valid ownership marker; output ISOs inside the work folder are rejected.
- Microsoft ISO downloads with a published SHA256 mismatch are deleted; missing published hashes are reported as unverified.
- Local-account passwords use Windows answer-file encoding, with a warning that it is reversible.
- Existing output ISO and SHA256 files are preserved until a replacement ISO has been built successfully.

## 1.2.2 — 2026-11-05

### Added
- Advanced mode: edition dropdown listing the ISO's editions to pick one by index, kept in sync with the index field.

## 1.2.1 — 2026-11-02

### Added
- Simple mode: build from a local ISO file as an alternative to downloading from Microsoft.
- Local ISOs are validated before use; the detected Windows version is shown and selected.

### Changed
- Simple window: larger minimum size to fit the ISO source option.

## 1.2.0 — 2026-11-01

### Added
- Newest ISO check in both windows: finds the latest Windows 10 / 11 release on Microsoft's download pages.
- Simple mode always builds from the newest release, with the built-in list as offline fallback.
- Automatic background update of the app and tweak lists, verified by SHA256 (can be turned off).

### Changed
- New app and button icon set.

## 1.1.0 — 2026-10-26

### Added
- Simple mode: one-click build (download, Home + Pro, Safe preset) with progress and cancel.
- Mode chooser at startup, with an option to remember the choice.
- Presets: built-in Safe and Aggressive, plus saving and loading custom presets.
- Unattended setup tab: generates `autounattend.xml` (local account, hardware-check bypass, region, privacy).
- Updates tab: integrates offline `.msu` / `.cab` updates into the image, boot image and WinRE.
- New optional privacy tweaks (telemetry, advertising ID, web search, Recall, Widgets and more).
- Optional Windows 11 hardware-requirement bypass, also applied to Windows Setup.
- App and tweak descriptions as tooltips in all four languages.
- Automatic oscdimg installation with signature check and clear error messages.

### Changed
- App and tweak lists moved to editable data files.
- Options are now organized in tabs and scroll at large font sizes.
- Home + Pro selection now works on all languages and never keeps N or Single Language editions.
- The boot image is modified on a copy; the original is kept if anything fails.
- Updated copyright notice.

### Credits
- [ChrisTitusTech/winutil](https://github.com/ChrisTitusTech/winutil) and
  [farag2/Sophia-Script-for-Windows](https://github.com/farag2/Sophia-Script-for-Windows) (MIT): privacy tweaks
  and presets.
- [Raphire/Win11Debloat](https://github.com/Raphire/Win11Debloat) (MIT): app list and ratings.
- [ntdevlabs/tiny11builder](https://github.com/ntdevlabs/tiny11builder): ideas only, no code copied.

## 1.0.0 — 2026-10-26
Initial release.

### Added
- Builds a debloated, bootable (BIOS + UEFI) ISO from an official Windows 10 or 11 ISO using Microsoft tools only.
- Graphical interface, console mode and dry run.
- Automatic detection of the Windows version and release in the image.
- Official ISO download from Microsoft with fast resumable downloads and SHA256 verification.
- Optional verified mirror when Microsoft cannot deliver.
- App removal with safe defaults; core components are protected.
- Offline registry tweaks for ads, suggestions, Copilot, Widgets, Teams and more.
- Edition selection: all, Home + Pro, or custom.
- Optional unattended setup with a local account.
- Image options: compression, component cleanup, split for FAT32 USB drives.
- Safe work-folder handling and automatic cleanup after every run.
- One-click oscdimg installation and a system check report.
- Interface in Vietnamese, English, Simplified Chinese and Khmer.
- Runs on Windows 7 SP1 to Windows 11 with PowerShell 2.0 or newer.
