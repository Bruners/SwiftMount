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
One-button smart mount for WoW Forever: summons your default or fastest favorite/random mount, switches to aquatic mounts in water, and lives right in the Mount Journal.

**Description:**  
SwiftMount Forever keeps mounting simple, fast, and native to Blizzard's UI:
- **One key to mount or dismount** — bind `SwiftMount -> Summon Mount / Dismount` in WoW's Keybindings UI or directly inside the Mount Journal.
- **Smart fastest-mount selection** — detects your riding skill and learned riding spells, filters to your fastest usable mounts, avoids repeating your last mount, picks aquatic mounts in water, and avoids underwater-only/turtle mounts on dry land.
- **Default Mount + `/mount random`** — set a default mount per character or opt in to the shared account-wide default without overwriting it on alts. Run `/mount random` anytime to summon a random fastest mount instead.
- **Native Mount Journal controls** — `Set Default` / `Clear Default` button, right-click menu entry, gold crown badge, synced **Prefer Favorites** checkbox reusing Blizzard's native Favorites, and combat-safe inline keybind button.
- **Clean built-in Options** — `Options -> AddOns -> SwiftMount` with no external libraries required.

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
3. **Automatic GitHub Webhook Packaging:**
   - Connect your GitHub repository in CurseForge project settings and pick **Tags only** (plain tags like `v1.0.0` publish as Release; `v1.0.0-beta1` as Beta; `v1.0.0-alpha1` as Alpha).
   - Generate a CurseForge author API token (`https://www.curseforge.com/account/api-tokens`).
   - Add a GitHub push webhook (`Settings -> Webhooks -> Add webhook`) pointing to:
     ```text
     https://www.curseforge.com/api/projects/1892298/package?token={token}
     ```
   - Never commit tokens or paste full webhook URLs in issues, READMEs, or screenshots.
4. **Release & Verify:**
   - Tag and push `v1.0.0` (do **not** also configure a separate CI upload workflow for the same tag).
   - Verify the resulting file in CurseForge **Files** (game version, channel, review status).
   - Download the built ZIP and inspect it with `tar -tf SwiftMount-1.0.0.zip` to confirm a top-level `SwiftMount/` folder, exact filename casing, and substituted `## Version:`.

## License

This project is licensed under the **BSD 3-Clause License** — see [LICENSE](LICENSE) for details.
