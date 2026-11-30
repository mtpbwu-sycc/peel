# Changelog

## 0.11.1 — 2026-11-30
- **Merge to PDF** now opens a window first: reorder files (drag or ↑↓), name the output, and choose the page size.
- New **All A4** page size (default): every page is scaled to fit A4 (landscape content on landscape A4), so pages from different sources look the same size. PDF pages stay vector.
- PDFs and images can now be merged together (mixing them used to fail).

## 0.11.0 — 2026-11-23
- New wheel styles: **Midnight** (deep navy with a glowing orange highlight), **Paper** (off-white, thin lines, black highlight) and **Citrus** (a different fruit color per sector). Glass is removed; if it was selected, Peel switches to Classic.
- The outer hover-progress ring is back, colored per style (black on Paper, the hovered sector's color on Citrus, no glow on flat styles).
- The center's hover glow follows the style — no orange glow on Paper, Frosted or Cartoon.
- Settings shows the style cards in a 3-column grid so the window no longer gets pushed wider.

## 0.10.5 — 2026-11-23
- Fixed a dark orange edge flashing on a sector the moment it lights up: the highlight now cross-fades between two complete layers with a short ease-out instead of a spring (which overshot the color), and the dark shadow behind highlighted labels is gone.

## 0.10.4 — 2026-11-20
- The notification bubble under the menu bar icon now springs out of its arrow (grows, slides down slightly, fades in) and shrinks back when it goes.
- Its shadow is softer and no longer cut off by a hard edge.

## 0.10.3 — 2026-11-20
- Fixed: without Accessibility permission, holding anywhere in Finder (empty space, toolbar) opened an empty wheel. Peel now asks Finder first and only opens the wheel when a file is actually selected; the toolbar area is ignored.
- Removed the orange progress ring around the wheel's edge (it flashed like a border while hovering a category). Hover progress is now a small ring under the sector's label.
- Word → PDF uses Microsoft Word by default when Word is installed (LibreOffice otherwise; can be switched off in Settings).

## 0.10.2 — 2026-10-31
- "Simple" style renamed **Frosted**; its grain is subtler and left off the highlighted sector.
- **Glass** is now truly clear: no blur behind the wheel, only a faint tint, bright edges and a reflection; labels get a soft glow so they stay readable on any background.

## 0.10.1 — 2026-10-30
- **Simple** style is now frosted glass: hazy white panels with a fine grain.
- **Glass** style is clearer: nearly transparent sectors with a thin bright rim (light from the top left) and a diagonal reflection; hover is a translucent orange.

## 0.10.0 — 2026-10-30
- **Wheel styles** (Settings › Wheel style): Classic, Simple (macOS menu look), Cartoon and Glass, with live previews; optional dark wheel in Dark Mode.
- Classic loses the white bevel band; Glass sectors are evenly translucent.
- **Open at login** (on by default) and **update check** (daily, shows "Peel x.y is available" in the menu; can be turned off).
- Settings opens scrolled to the top.

## 0.9.3 — 2026-10-27
- Fixed: holding a file perfectly still could leave the wheel empty (just a white circle) when Accessibility isn't granted. Peel now keeps asking Finder for the selection while the wheel is open, and shows "Reading file…" in the center meanwhile.

## 0.9.2 — 2026-10-27
- **Word → PDF with Microsoft Word** (optional, Settings › Word → PDF): same layout as exporting from Word yourself. Off by default — it's slower (about 15–25 s per file) and Word may use Microsoft's online service to make the PDF. Falls back to LibreOffice if Word fails; Word is closed again afterwards if Peel had to open it.
- Settings notes are left-aligned; the English Shortcuts note says "Process with Peel".

## 0.9.1 — 2026-10-19
- New illustrated demo animation (English and Chinese) in the Getting Started guide and the README; the app download is smaller.
- English "Created" message uses English quotes (was showing Chinese brackets).
- Dev: `Peel --demo DIR [--en|--zh] [--frames …]` renders the demo animation frame by frame.

## 0.9.0 — 2026-10-19
- **Getting Started guide** on first launch: choose your language first, then a demo of the wheel, permissions with live status (ticks itself once granted), one-click component install, and the three ways to open the wheel. Reopen it from the menu bar icon › Getting Started….
- The Services entry is now **Process with Peel** on English systems (用 Peel 处理 on Chinese ones); the Finder permission prompt is localized too.
- Accessibility is described as recommended, not required: long-press still works without it.

## 0.8.4 — 2026-10-19
- Removed the globe icon from the 语言 / Language menu item so it matches the other items.

## 0.8.3 — 2026-10-19
- Language follows the system language on first launch (English on non-Chinese Macs).
- Language switch moved to the menu bar as **语言 / Language**, readable in both languages; switching now updates open windows immediately.
- Fixed the color swatch's selection ring being clipped on the left.

## 0.8.2 — 2026-10-19
- The default watermark text now follows the app language (English UI no longer starts with Chinese text).
- "1 page" instead of "1 pages" in the watermark window.
- README: screenshots of watermark, signature, redaction and settings.

## 0.8.1 — 2026-10-19
- Fixed: in **Redact**, the black box landed away from where you dragged (offset by the page margin).
- Fixed the release build script on GitHub Actions.

## 0.8.0 — 2026-10-19
First public release.
- English README, MIT license, privacy note, automatic DMG builds on GitHub.

## 0.7.3 — 2026-10-19
- Tidier credit line in About.

## 0.7.2 — 2026-10-19
- Shorter component descriptions so the Components window doesn't wrap awkwardly.

## 0.7.1 — 2026-10-17
- New **Settings window** (⌘,): long-press, hold / hover timings, shortcuts, language, permissions. The menu-bar menu now only holds everyday actions.

## 0.7.0 — 2026-10-17
- **⌥⇧P** opens the wheel for the files selected in Finder.
- Right-click › Services › **用 Peel 处理** (Process with Peel).

## 0.6.x — 2026-10-16
- **Watermark** for PDFs and images: tiled diagonal text, templates, color / opacity / size / angle / spacing, optional flattening so it can't be removed.
- **PDF signature**: hand-drawn, typed or saved signatures, optional date, placed by dragging.
- Hold / hover timings adjustable with sliders; ID-photo framing never crops past the bottom of the photo.

## 0.5.0 — 2026-10-16
- **ID photo**: background swap, face-aware framing, Chinese and visa sizes, optional 6-inch print sheet.
- **Cutout** to transparent PNG (on-device Vision).

## 0.4.0 — 2026-10-16
- **Compress to a target size** (≤ 2 MB / 1 MB / 500 KB / custom) for images and PDFs, each file meeting the limit on its own.

## 0.3.x — 2026-10-16
- **Screenshots** with ⌥⇧S: Save / Copy / Copy Text (OCR) / Pin. Never auto-saved.
- Drag the screenshot thumbnail straight into a folder or another app.

## 0.2.0 — 2026-10-13
- Long-press wheel with multi-level sectors per file type.
- Documents, images and PDFs: convert, compress, merge, zip; audio & video conversion with progress.
- Image / PDF editing: crop, resize, background, metadata, split, rotate, redact.
- App icon, universal DMG, one-click component installer, Chinese / English UI.
