# Changelog

## v1.0.0
- Initial release of **SwiftMount** (**SwiftMount Forever** on CurseForge) for WoW Forever (`1.60.1.71037`, Interface `16001`).
- One-button WoW keybinding (`SwiftMount` -> `Summon Mount / Dismount`), `/mount`, and `/swiftmount` slash commands.
- Summons your Default Mount when set, or a random fastest usable mount based on riding skill and environment (use `/mount random` or `/swiftmount random` to override; modifier keybinds work cleanly without triggering random mode).
- Mount Journal controls: `Set Default` / `Clear Default` button, synced `Prefer Favorites` checkbox reusing Blizzard's native Mount Journal favorites (falls back to all fastest mounts when none match), `Options` button in the bottom-right corner aligned with `Set Default`, right-click context menu entry, gold crown badge (stored in a weak-keyed table to avoid mutating Blizzard frames), and combat-safe inline keybind capture button (with right-click cancel while capturing) synced with `UPDATE_BINDINGS`.
- Built-in Settings panel (`Options -> AddOns -> SwiftMount`) with options for fastest mounts, prefer favorite mounts, weighted prefer rarer mounts (`5×` rare/special/drop/pack, `2×` class, `1×` starter racial), per-character opt-in account-wide default mount (alts can opt out without overwriting the shared default), aquatic preference in water (water preference takes priority over non-aquatic default mounts when swimming/submerged), per-character class mobility fallback (off by default), and an `Open Mount Journal` button (closes settings and opens the Mount Journal out of combat).
- Security & performance hardening: SavedVariables type/range sanitization, macro-name character sanitization, deduplicated secure `SetAttribute` updates, `PLAYER_LOGIN` unregistration, and skipping `UPDATE_BINDINGS` refreshes while Mount Journal is hidden.
- Verified WoW Forever `1.60.1` `mountTypeID` speed classification (`60%`, `100%`, and scaling mounts) replacing tooltip `"rideable"` fallback, plus `Riding Turtle` (`30174`) aquatic/land handling and a `UnitOnTaxi("player")` guard.
- Indoor, moving, and combat class mobility fallbacks (opt-in per character, off by default) via `SecureActionButtonTemplate` (`SwiftMountActionButton` / `/click SwiftMountActionButton`): casts Travel Form, Aquatic Form, Cat Form, Ghost Wolf, Aspect of the Cheetah, Sprint, or Blink when mounting is blocked, with automatic legacy binding migration.
- Dynamic button width fitting for localized labels (including keybind listening prompt).
- Cached collected mounts with single-pass zero-allocation mount selection, persistent mount profiles, `NEW_MOUNT_ADDED` / `MOUNT_JOURNAL_SEARCH_UPDATED` / `C_MountJournal.SetIsFavorite` cache invalidation, and `ADDON_LOADED` unregistration once initialized.
- Updated `X-Category` to `Companions` for CurseForge alignment.
- Added in-game AddOns list icon (`Media/icon.tga` via `## IconTexture:`).
- Localized across all 11 WoW client locales (`enUS` base + 10 AI-assisted, unreviewed locale files).
