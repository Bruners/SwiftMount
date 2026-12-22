# SwiftMount Forever

<p align="center">
  <img src="assets/logo.png" alt="SwiftMount Forever Logo" width="128" height="128" />
</p>

Lightweight, zero-dependency World of Warcraft Forever addon (`SwiftMount`) that summons your Default Mount or a random fastest usable mount via a native WoW keybinding or `/mount`, with compact controls right inside the Mount Journal.

> **CurseForge Title:** SwiftMount Forever  
> **Addon Folder / TOC:** `SwiftMount` (`SwiftMount.toc`)  
> **Target Client:** World of Warcraft Forever (`1.60.1.71037`, Interface `16001`)  
> **Pinned Source Reference:** `Gethe/wow-ui-source` commit `734f065329cff4992835b01a84f210a297db91b6`

---

## CurseForge Listing Copy

**Summary:**  
One-key smart mount for WoW Forever: summons your default or fastest favorite/rare mount, switches to aquatic mounts in water, and falls back to class mobility spells indoors or in combat.

**Description:**  
**SwiftMount Forever** is a lightweight, zero-dependency smart mount addon built specifically for **World of Warcraft Forever** (`1.60.1`). Press one key to mount, dismount, swim, or trigger your class movement spell — managed directly inside Blizzard's Mount Journal with zero extra windows.

- **One Key for Everything:** Bind `SwiftMount -> Summon Mount / Dismount` in WoW's Keybindings UI or directly inside the Mount Journal (`Mount Key` button). Works with keyboard, mouse, wheel, and gamepad bindings.
- **Optional Class Mobility Fallbacks (Off by Default):** Enable per character to press your mount key indoors, while moving, or in combat and automatically cast your class mobility spell — **Travel Form**, **Aquatic Form**, **Cat Form**, **Ghost Wolf**, **Aspect of the Cheetah**, **Sprint**, or **Blink**.
- **Smart Fastest & Aquatic Selection:** Built on verified WoW Forever mount speed data. Automatically picks your fastest usable mounts for your riding skill, avoids repeating your last mount, switches to aquatic mounts in water, and keeps underwater/turtle mounts off dry land.
- **Prefer Rarer Mounts:** Weights rare drop, raid, prestige, and special mounts (`5×`) and class mounts (`2×`) above starter racial mounts (`1×`) so your rare mounts appear more often while keeping your whole collection in rotation.
- **Native Mount Journal Favorites:** Reuses Blizzard's built-in **Set Favorite** stars with a synced **Prefer Favorites** toggle right inside the Mount Journal — automatically falls back to all fastest mounts if no favorites match.
- **Per-Character or Account-Wide Default Mount:** Crown any mount as your Default Mount (`Set Default` button or right-click menu, marked with a gold crown badge). Opt in to a shared account-wide default per character so alts can choose their own mount without overwriting your main's default.
- **Zero Bloat, Native UI:** No external libraries, no custom frames to drag around, full **Options -> AddOns -> SwiftMount** integration (with one-click buttons between Settings and the Mount Journal), custom in-game AddOns list icon, and localization for all **11 WoW client languages**.

**Quick Start:**
1. Open the **Mount Journal** (`Shift+P` by default).
2. Click **Mount Key** in the top-right corner and press any key to bind it.
3. *(Optional)* Select a mount and click **Set Default**, toggle **Prefer Favorites**, or click **Options** to customize behavior.

**Slash Commands:**
- `/mount` *(or `/swiftmount`)* — Dismount, or summon your Default / random fastest mount.
- `/mount random` *(or `/mount r`)* — Summon a random fastest usable mount even when a Default Mount is set.
- `/mount clear` — Clear your active Default Mount.
- `/mount options` *(or `/mount config`)* — Open SwiftMount settings.
- `/mount help` — Print command usage.

---

## Features
- **Keybinding:** `SwiftMount` -> `Summon Mount / Dismount` in WoW's default Keybindings UI (`AddOns` category).
- **Default Mount:** Summons your Default Mount when set; otherwise picks randomly among your fastest usable mounts. Run `/mount random` (or `/swiftmount random`) to force a random fastest mount. The **Account-wide default mount** toggle is saved per character so alts can opt out and set their own default without overwriting the shared account default.
- **Speed & Environment Awareness:** Uses verified WoW Forever `mountTypeID` tables (since Forever tooltips omit `%` speeds) to distinguish `60%`, `100%`, and scaling mounts, respects riding skill (`C_SkillInfo.GetSkillLineInfoByID(762)`) and known riding spells (`C_SpellBook.IsSpellKnown`), supports optional weighted **Prefer rarer mounts** (`5×` rare drops/raid/prestige/pack, `2×` class, `1×` starter racial), prefers aquatic mounts in water, and avoids underwater-only/turtle mounts on land.
- **Cache Freshness:** Invalidates cached mount profiles on `SKILL_LINES_CHANGED`, `SPELLS_CHANGED`, `COMPANION_LEARNED`, `COMPANION_UNLEARNED`, and `NEW_MOUNT_ADDED`.
- **Native Favorites Support:** Reuses Blizzard's built-in Mount Journal Favorites (no separate window/interface). Star mounts via right-click -> *Set Favorite*; random selection picks from your fastest usable favorites when enabled, seamlessly falling back to all fastest usable mounts if none match.
- **Mount Journal Controls:**
  - `Set Default` / `Clear Default` button next to the Mount button (auto-sized for translated labels).
  - Synced `Prefer Favorites` checkbox beside `Set Default` (kept in sync with `Options -> AddOns -> SwiftMount`).
  - `Options` button in the bottom-right corner to open SwiftMount settings directly (out of combat).
  - Right-click context menu option (`Set as Default Mount` / `Clear Default Mount`).
  - Gold crown badge on the Default Mount row (non-interactive overlay).
  - Inline `Mount Key` capture button in the top-right header (left-click to bind keyboard/mouse/gamepad/wheel, `Esc` or right-click cancels while capturing, right-click clears when idle; automatically cancels on hide or combat; auto-sized for translated labels).
- **Options:** Built-in `Options -> AddOns -> SwiftMount` panel:
  - Prefer fastest mounts
  - Prefer favorite mounts
  - Prefer rarer mounts
  - Account-wide default mount (per character)
  - Prefer aquatic mounts in water
  - Class mobility fallback (per character, off by default)
  - Open Mount Journal button (closes settings and opens the Mount Journal out of combat)
- **Class Mobility Fallbacks (Secure Keybind, disabled by default):** When enabled for the current character, pressing your SwiftMount keybind (or `/click SwiftMountActionButton`) indoors, while moving, or in combat automatically falls back via `SecureActionButtonTemplate` to your class mobility spell (**Travel Form** / **Aquatic Form** / **Cat Form**, **Ghost Wolf**, **Aspect of the Cheetah**, **Sprint**, or **Blink**). Legacy `SWIFTMOUNT_SUMMON` bindings migrate automatically on login. Note: `/mount` and `/swiftmount` slash commands cannot cast protected spells directly.
- **In-Game AddOns List Icon:** Ships a 128×128 uncompressed 32-bit RGBA texture (`Media/icon.tga`) referenced via `## IconTexture:` in `SwiftMount.toc`.

## Slash Commands
- `/mount` (or `/swiftmount`) — Dismount if mounted, else summon Default Mount or random fastest mount.
- `/mount random` (or `/mount r`) — Force a random fastest usable mount.
- `/mount clear` — Clear the active Default Mount.
- `/mount options` (or `/mount config`) — Open SwiftMount settings (out of combat).
- `/mount help` — Show command usage.

## Localization Coverage

| Locale | Language | File | Keys | Review Status |
|---|---|---|---|---|
| `enUS` | English (base) | `Locales/Base.lua` | 45/45 | Base fallback catalog |
| `deDE` | German | `Locales/deDE.lua` | 44/44 | AI-assisted / unreviewed |
| `esES` | Spanish (EU) | `Locales/esES.lua` | 44/44 | AI-assisted / unreviewed |
| `esMX` | Spanish (LatAm) | `Locales/esMX.lua` | 44/44 | AI-assisted / unreviewed |
| `frFR` | French | `Locales/frFR.lua` | 44/44 | AI-assisted / unreviewed |
| `itIT` | Italian | `Locales/itIT.lua` | 44/44 | AI-assisted / unreviewed |
| `koKR` | Korean | `Locales/koKR.lua` | 44/44 | AI-assisted / unreviewed |
| `ptBR` | Portuguese (BR) | `Locales/ptBR.lua` | 44/44 | AI-assisted / unreviewed |
| `ruRU` | Russian | `Locales/ruRU.lua` | 44/44 | AI-assisted / unreviewed |
| `zhCN` | Simplified Chinese | `Locales/zhCN.lua` | 44/44 | AI-assisted / unreviewed |
| `zhTW` | Traditional Chinese | `Locales/zhTW.lua` | 44/44 | AI-assisted / unreviewed |

All 10 non-English locales inherit `L.ADDON_NAME = "SwiftMount"` from `Locales/Base.lua`. Contributions and native-speaker wording reviews are welcome.

## Controller Notes
- All Mount Journal buttons (`Set Default`, `Options`, `Mount Key`) and the `Prefer Favorites` checkbox register with `SmartNavigation_MarkFrameFocusable` when present.
- The Default Mount badge is a non-interactive texture so it never intercepts mouse or gamepad focus.
- Keyboard/gamepad capture only activates while explicitly listening and releases on `Esc`, `OnHide`, or entering combat.
- Physical gamepad hardware testing has **not** been run yet.

## CurseForge Publishing Setup

`SwiftMount.toc` uses `## Version: @project-version@`, which CurseForge's packager automatically substitutes with the release tag (e.g. `v1.0.0`).

1. **Create the project on CurseForge:**
   - Open the CurseForge author dashboard and create a new **World of Warcraft** addon named **SwiftMount Forever**.
   - Paste the summary/description above, upload `assets/logo.png` as the project logo, set primary category **Companions** (optional secondary: **Miscellaneous** and/or **Action Bars**), and select the **BSD** license.
   - Upload the initial release ZIP (`SwiftMount-1.0.0.zip`) for moderation so the project goes live.
2. **Project ID (configured):**
   - `SwiftMount.toc` includes `## X-Curse-Project-ID: 1892298`.
3. **Automatic GitHub Actions Packaging (`BigWigsMods/packager@v2`):**
   - Configured in `.github/workflows/release.yml` — runs on `v*` tag pushes (and manual `workflow_dispatch`).
   - Add your CurseForge author API token (`https://www.curseforge.com/account/api-tokens`) as a GitHub repository secret named `CF_API_KEY` (`Settings -> Secrets and variables -> Actions`).
   - Do **not** also enable the CurseForge hosted push webhook for the same tags, or releases will upload twice.
   - Never commit tokens or paste them in issues, READMEs, or screenshots.
4. **Release & Verify:**
   - Tag and push a version tag (e.g. `v1.0.0` for Release, `v1.0.0-beta1` for Beta, `v1.0.0-alpha1` for Alpha).
   - Confirm the GitHub Actions run attaches `SwiftMount-<tag>.zip` to a GitHub Release and uploads it to CurseForge **Files** (check game version, channel, and review status).
   - Download the built ZIP and inspect it with `tar -tf SwiftMount-1.0.0.zip` to confirm a top-level `SwiftMount/` folder, exact filename casing, and substituted `## Version:`.

## License

This project is licensed under the **BSD 3-Clause License** — see [LICENSE](LICENSE) for details.
