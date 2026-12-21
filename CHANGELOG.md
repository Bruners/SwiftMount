# Changelog

## v1.0.0
- Initial release of **SwiftMount** (**SwiftMount Forever** on CurseForge) for WoW Forever (`1.60.1.71037`, Interface `16001`).
- One-button WoW keybinding (`SwiftMount` -> `Summon Mount / Dismount`), `/mount`, and `/swiftmount` slash commands.
- Summons your Default Mount when set, or a random fastest usable mount based on riding skill and environment (hold `Shift` or use `/mount random` to override; skips Shift override when `SHIFT-` is part of your keybind).
- Mount Journal controls: `Set Default` / `Clear Default` button, right-click context menu entry, subtle cyan star badge, and combat-safe inline keybind capture button (with right-click cancel while capturing) synced with `UPDATE_BINDINGS`.
- Built-in Settings panel (`Options -> AddOns -> SwiftMount`) with options for fastest mounts, account-wide default mount, and aquatic preference in water (water preference takes priority over non-aquatic default mounts when swimming/submerged).
- Dynamic button width fitting for localized labels (including keybind listening prompt).
- Cached collected mounts with single-pass zero-allocation mount selection, persistent mount profiles, `NEW_MOUNT_ADDED` cache invalidation, and `ADDON_LOADED` unregistration once initialized.
- Localized across all 11 WoW client locales (`enUS` base + 10 AI-assisted, unreviewed locale files).
