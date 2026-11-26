# Changelog

[Русский](CHANGELOG.ru.md)

Find installers in [GitHub Releases](https://github.com/376east/burrow/releases) and detailed development history in Git.

## [0.16.0] - 2026-11-21

- Build and launch Minecraft profiles from the updated workspace. Pack settings stay intact during cancellation, and preparation errors include recovery actions.
- Install a versioned package for Windows, macOS or Linux. GitHub Actions verifies the packages before publication.

## Development history

- Loading or failed compatibility inventories no longer replace the saved loader with Vanilla or turn off OptiFine. Preparation can be cancelled from Play: Burrow waits for the current file operation to finish safely and reopens without starting Minecraft.

- The play screen explains preparation readiness and launch blockers. Failed launches offer retry, focused access to Java and memory settings, and an expandable log. Configuration recovery prevents duplicate reads and reports retry failures.

- Play offers an optional authored 3D illustration with day, biome, and camera controls. It does not represent a real world or modpack contents, loads separately, and falls back to static artwork for reduced motion or GPU failure.

- The Play workspace now combines its illustration and launch form with actual content alongside. A quick memory slider persists the canonical configuration and blocks launch until saving finishes. Installed-mod search matches names and filenames; repeated toggles and mutations during launch are blocked.

- The shared undici HTTP client now requires 7.30.1, addressing advisories published after the previous build, including [a process crash on malformed Content-Encoding](https://github.com/advisories/GHSA-xjj6-f33q-929c). This clears the required production audit gate.

- Play combines its artwork and controls into a compact launch area, with advanced settings above pack content and a denser mod toolbar. The selected loader frame moves like an inventory slot and respects reduced motion. Content tabs no longer intercept vertical scrolling, and empty Vanilla instances keep add-mod actions disabled.

- The demo and screenshots use Burrow 0.14.0, with captions below the window and a local Windows option for Russian speech. Provenance separates frame checks from pending human listening. Reviewed macOS baselines reflect the new copy and wrapping theme actions.

- The game shell uses angular controls, a compact launch screen, and quieter surfaces, with decorative labels and artwork hover zoom removed. Play, pack, and theme guidance is clearer in Russian and English. Theme import and export actions wrap without clipping.

- Mod metadata uses the patched TOML parser 1.9, removing the known quadratic parsing of flat keys ([GHSA-r4xh-jqrq-34v2](https://github.com/advisories/GHSA-r4xh-jqrq-34v2)).

- Fabric discovery in the installation harness reuses the Minecraft manifest from the selected provider instead of requesting it again through the default provider.

- Source smoke for the Fabric stage launches Fabric and requires loader evidence alongside graphics and resources; a successful Vanilla install no longer substitutes for a failed Fabric launch.

- Archive import collisions preserve existing data and the original file-open error; a read failure removes only the file created by that write.

- Switching instances resets the memory input draft to the new instance's saved value, even when both instances allocate the same RAM.

- The branch moved from `0.13.0` to `0.14.0` and dropped the internal `next.N` suffix. Preview status was shown separately.

- Classic last-launch history survives a storage failure during migration; malformed legacy entries are not published as valid launches.
- Force restart shows pending and failure states, allows retry and shares a pending process-stop request across navigation.
- Guides no longer list the resolved XMCL audit as a current blocker; the package smoke example now matches Next.7.
- Input errors and select hints are associated with their controls for screen readers, preserving caller-provided descriptions.
- Java settings show scan/selection failures and allow retry; failure to read the saved choice no longer presents Auto as an available confirmed setting.
- Force restart is available in the shared status strip for Library sessions and supporting screens without switching launch modes.
- Burrow Link uses the full numeric input port (`1e3` means 1000); invalid ports are rejected before changing instance configuration or starting networking.
- Overlapping Java scans across navigation share their result so a late response cannot invalidate the available selection.

## [1.0.0-next.7] - 2026-10-04

- Fixed packaged startup with an Electron-compatible ESM import of the CommonJS task package; native Node ESM checks cover completion and cancellation.
- Split service functions and UI components to meet existing complexity limits without raising budgets.
- Updated the XMCL dependency chain and download integrity checks; files are published after hash validation and failed candidates preserve existing files.
- Fixed English/Russian catalog readiness, viewport dimensions and fixture navigation.
- Long or empty operation errors remain journal-compatible; environment preflight uses the active npm CLI on Windows.

## [1.0.0-next.6] - 2026-10-03

- Play now features a block-world panorama with a cabin, campfire and portal, stronger typography and a shorter introduction. Artwork is stored as WebP.
- Refreshed navigation and consistent controls and panel geometry. Settings has icons; the selected modloader has a clearer border.
- Pack cards use compact square covers with adjacent titles and bottom-aligned actions. Details removes redundant nested panels and uses clearer game requirement labels.
- Added brief press and hover feedback without layout shifts. Motion respects the launcher setting and the system reduced-motion preference.
- Updated the Undici network library and fixed the window icon path when the development server address is empty.

## [1.0.0-next.5] - 2026-09-16

- Fixed Modrinth and CurseForge imports: required files are installed before publication, archive overrides reach the instance directory, and Minecraft and loader versions follow the manifest.
- Mod updates replace the old file with rollback on failure and preserve disabled state. Content changes share the update and deletion queue.
- Launches reject duplicate requests and account changes during authentication. Game state survives renderer reloads.
- Fixed delayed catalog navigation, retries after partial installation, and stale screenshot list responses.
- Java selection is restored when settings open; Auto is available again. Backups include saved themes, and invalid background parameters are normalized.
- Play stays inside the window at increased UI scale. Settings keyboard navigation follows the responsive tab layout.

## [1.0.0-next.4] - 2026-09-16

- The library loads pack metadata in one request instead of reading the entire catalog for each card.
- Offscreen cards skip rendering. Removed the staggered entrance animation that delayed large libraries.

## [1.0.0-next.3] — 2026-09-15

- Memory range contracts after manual input and stays stable during dragging. Added explanations for Java, game window size, launch arguments, and downloads.
- Selecting a pack or switching loaders preserves catalog and content tabs. Fixed empty gallery width, action sizing, and redundant dividers.
- Settings can restart the tour. Added Plum, Copper, Frost, and Parchment presets while retaining existing themes. Content fallback uses a block mosaic.
- Remote modpacks expose their official page and selected archive contents, grouped by type. Preview is limited to 32 MB and the first 500 entries.

## [1.0.0-next.2] — 2026-09-14

- Fixed content action wrapping, library filters, and modpack cover/title sizing. Update notices no longer push actions outside the window.
- Modpack refresh retains its workspace and scroll position; content tabs no longer reload when translation or notification references change.
- Restored the colorful cave mark and segmented modloader control. Advanced settings expand smoothly and respect motion preferences.
- Memory supports manual values up to 256 GB, with a normal slider range of 1–32 GB and an explanation of initial memory.
- Language selection remains visible. Tour order matches navigation; Together includes step-by-step instructions.

## [1.0.0-next.1] — 2026-09-14

- Burrow Next moves the launcher to a four-page shell: Play, Library, Together, and Settings. Settings opens as a page and retains entered data and scroll position while moving to another area.
- The interface uses neutral light and dark themes, a separate user accent, restrained motion, and new artwork and icons.
- A Windows pilot of two identical model scenes kept Electron + React: median ready time was 392.7 ms and private bytes were 301.2 MiB, compared with 991.4 ms and 325.2 MiB for Tauri + Node. This is not a full-product, network, or Minecraft-launch test.
- Next uses an isolated userData directory; its built-in updater is disabled.

This prerelease is not a claim of public-release readiness. A release-level Windows/macOS/Linux pass, Microsoft Auth, package signing, PostHog confirmation, and CurseForge conditions remain open limits.

## [0.15.0] — 2026-09-14

- Save, apply, rename and delete personal themes with their accent, mode, colors and background effects. Presets are Neutral, Warm Stone, Ocean and dark-only Midnight.
- Settings tabs preload and retain state. Done stays in the shared header; accounts, mods, resource packs and shaders use consistent panels and actions.
- Selecting a modpack no longer reloads filters. Resource refresh preserves the visible list. Fixed the 8 GB memory tick, removed dialog arrival scaling and replaced the default modpack cover.

## [0.14.0] — 2026-09-14

- Redesigned the interface with neutral light and dark themes, an independent user accent and consistent control sizes. Settings use flat sections and readable toggle rows. The home screen uses a static landscape. Fixed preset colors in dark mode, clipped focus outlines and toggle alignment. Sidebar fields remain stable when switching modes, download settings open immediately, and custom colors include a labeled preview. The easter egg remains. The library emphasizes covers, the sidebar collapses in narrow windows, and hidden controls stay out of keyboard navigation.
- Burrow Link distinguishes local readiness, peer connection, and game streams; timeouts are visible and closed attempts stop waiting.
- Modpack updates preserve user files and launch settings. Unsafe legacy CurseForge updates stop before replacing data.
- Fixed operation recovery after catalog commits, atomic game settings writes, and network races.
- Java selection targets the edited instance and survives other settings changes; Classic uses canonical configuration. Quilt is explicitly rejected.
- Fixed onboarding completion, startup with an occupied authentication port, safe sign-in errors, and handler rebinding for recreated windows.
- Opening the game folder accepts only native selection. Upgrade checks verify real settings, statistics, and a selected instance; dependencies address known vulnerabilities.
- Fixed Windows portability of automated checks.

## [0.13.0] — 2026-08-09

### Added

- An explicit first-run analytics choice with an equally prominent decline path and later control in settings.
- Privacy-preserving product metrics for application and Minecraft startup, onboarding, modpack catalog use, updates, operations, failures, and Burrow Link sessions.

### Changed

- Analytics events are constrained by a versioned contract, safe categorical values, and coarse duration, count, and traffic buckets.
- Unsent events expire after seven days, retry with stable insertion identifiers, and are removed immediately when analytics is disabled.

### Privacy

- Analytics creates no person profiles and sends no IP-derived location, accounts, paths, search queries, logs, error text, or invitation secrets.
- Burrow Link attempt correlation uses a one-way identifier derived from the random room secret without transmitting that secret.

## [0.12.0] — 2026-08-08

### Added

- A bilingual Russian/English launcher for vanilla Minecraft and managed modpacks.
- Burrow Link multiplayer invitations, modpack sharing, settings backup, guided onboarding, and privacy-first optional analytics.
- Cross-platform Windows, macOS, and Linux packages with checksums and automated native smoke evidence.

### Changed

- Standardized the application ID, user-data directory, persistent schema marker, temporary workspaces, and public protocols on the Burrow identity.
- Made invitations, modpack share codes, settings backups, package upgrades, and anonymous analytics use only their current Burrow formats.
- Removed pre-public migration branches and obsolete namespaces before external adoption.

### Security

- Hardened Electron windows, IPC validation, navigation, archives, downloads, credential storage, updater behavior, and renderer isolation.
- Anonymous analytics stays disabled until explicit consent and sends only allowlisted product events without persons, IP-derived location, paths, accounts, logs, or room secrets.

### Release

- Release publication is tag-last: every platform package and required check must finish before the exact commit is tagged and published.
- Publisher signing and macOS notarization are not configured; the release notes and user guide state the resulting operating-system warnings.
