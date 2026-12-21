# Changelog

## v1.0.0
- Initial release of **SwiftMount** (**SwiftMount Forever** on CurseForge) for WoW Forever (`1.60.1.71037`, Interface `16001`).
- One-button WoW keybinding (`SwiftMount` -> `Summon Mount / Dismount`) and `/mount` slash command.
- Summons your Default Mount when set, or a random fastest usable mount based on riding skill and environment (hold `Shift` or use `/mount random` to override).
- Mount Journal controls: `Set Default` / `Clear Default` button, right-click context menu entry, subtle cyan star badge, and combat-safe inline keybind capture button synced with `UPDATE_BINDINGS`.
- Built-in Settings panel (`Options -> AddOns -> SwiftMount`) with options for fastest mounts, account-wide default mount, and aquatic preference in water.
- Dynamic button width fitting for localized labels.
- Registered `NEW_MOUNT_ADDED` for mount cache invalidation; tailored ground and aquatic mount selection for WoW Forever.
- Localized across all 11 WoW client locales (`enUS` base + 10 AI-assisted, unreviewed locale files).
