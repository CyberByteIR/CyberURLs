# Changelog

All notable changes to CyberURLs are documented here.

## v2.2.4 — 2026-12-22

### Changed

- IoC Enrichment Tool (ICET) moved from Malware & Threat Intel → Threat Intelligence Platforms to the top of Network & Infra, above the first subcategory, because it spans several of them.
- DeFlock ALPR Map now links to the site root (`maps.deflock.org`) instead of a preset Indiana view, and "(IN)" is dropped from its name.

Network & Infra goes 34 to 35 and Malware & Threat Intel 18 to 17; the total stays at 169 resources.

## v2.2.3 — 2026-12-22

### Added

- IoC Enrichment Tool (ICET, `icet.jeremybrice.com`) under Malware & Threat Intel → Threat Intelligence Platforms, marked as an author favorite. Sign-in required; confirmed reachable (`200`) before adding.

### Changed

- DeFlock ALPR Map moved from Indiana → Vehicles & Geography to OSINT & People → Vehicles.
- IMEI.info and DFIR Dominican are now marked as author favorites; RansomLook no longer is.

### Removed

- The CompTIA & Vendor Certification subcategory and its 8 links from Training & Certs.

Malware & Threat Intel goes 17 to 18, OSINT & People 11 to 12, Training & Certs 22 to 14, Indiana 12 to 11, favorites 14 to 16, subcategories 46 to 45, and the total to 169 resources.

## v2.2.2 — 2026-12-22

### Changed

- Subcategory titles are lighter and larger (contrast 2.1:1 to 7.3:1, 9px to 11px).
- Host labels are lighter and larger (contrast 2.0:1 to 5.2:1, 9px to 10px; 8.5px to 10px on phones).

### Fixed

- Long host labels ran past the right margin on narrower screens. They now shorten with an ellipsis.

## v2.2.1 — 2026-12-22

### Changed

- Share Tech Mono and Barlow are back, embedded in the page (Latin subset) instead of loaded from Google Fonts. The page still makes no external requests. Original files and SIL Open Font License texts are in `fonts/`.
- The Content Security Policy allows embedded fonts only (`font-src data:`) and hashes the new font style block.
- The old GitHub Pages address now redirects to https://cyber.jeremybrice.com/, from the `pages-redirect` branch.

## v2.2.0 — 2026-12-22

### Added

- Hosting at https://cyber.jeremybrice.com/. `deploy/deploy.ps1` uploads the tagged release over SFTP with a pinned host key and credentials from the DPAPI store, then verifies the live site.
- `.htaccess` for the new host: HTTPS redirect, framing blocked, and `no-referrer` and cross-origin isolation headers.

### Changed

- Chainalysis Field (`field.chainalysis.com`, no longer resolves) replaced with Chainalysis Rapid (`rapid.chainalysis.com`).
- Panel headers use one shared click listener instead of inline `onclick` attributes, and the script counts resources itself instead of using a hard-coded total.

### Security

- Content Security Policy that allows only the page's own style and script blocks, by SHA-256 hash.
- `no-referrer` policy, so linked sites no longer see that a visitor came from this page.
- Removed the Google Fonts import. The page now makes no external requests and uses installed system fonts.
- `.gitignore` covers local assistant files and stray credential files.

The total stays at 176 resources.

## v2.1.18 — 2026-11-25

### Changed

- Shortened the display name of DHS National Cyber Situational Awareness Room to "DHS Nat'l Cyber Sit. Aware. Room" so the `share.dhs.gov` host label is no longer pushed out of alignment in Federal & Fusion Portals.

## v2.1.17 — 2026-11-25

### Added

- DHS National Cyber Situational Awareness Room (`share.dhs.gov/cyber`) under LE Databases → Federal & Fusion Portals, after the HSIN entries. Confirmed reachable (`200`) before adding.

### Removed

- Take It Down (NCMEC / FTC) from OSINT & People → People & Identity. It is a content-removal service for victims, not an OSINT resource.

OSINT & People goes 12 to 11 and LE Databases 13 to 14; the total stays at 176 resources.

## v2.1.16 — 2026-11-17

### Changed

- DHS HSIN – CYMC and DHS HSIN – CIN (Federal & Fusion Portals) now point to the site roots `hsin.dhs.gov/dhs/cymc` and `hsin.dhs.gov/collab/CIN`, dropping the `/Pages/default.aspx` suffix.

## v2.1.15 — 2026-10-15

### Added

- Favicon: `favicon.svg` (primary), `favicon.ico` (16/32/48 fallback), and `apple-touch-icon.png` (180, full-bleed for iOS masking), linked from `index.html`. Blue bookmark ribbon with a crosshair on the dashboard's dark panel, drawn from the page palette (`--bg`, `--accent`, `--text`).

## v2.1.14 — 2026-10-14

### Added

- NW3C Course Catalog (`nw3c.org/UI/CourseCatalog.html`) under Training & Certs → Law Enforcement Academies, after PLE Training. Confirmed reachable (`200`) before adding.

Training & Certs goes 21 to 22, and the total to 176 resources.

## v2.1.13 — 2026-10-14

### Added

- NW3C ALPHA Warrant Generator (`nw3c.org/UI/AlphaWarrant.html`) under Legal Process → Templates & Reference, beside the KCPAO templates. Generates 2703(d) orders, PRTT applications, search warrants, NDOs, and certificates of authenticity. Confirmed reachable (`200`) before adding.

Legal Process goes 8 to 9, and the total to 175 resources.

## v2.1.12 — 2026-10-07

### Added

- TRM Blockchain Legal Library (`trmlabs.com/blockchain-legal-library`) under Cryptocurrency → Reference, beside the Chainalysis entity categories. Public page, confirmed reachable (`200`) before adding.

Cryptocurrency goes 12 to 13, and the total to 174 resources.

## v2.1.11 — 2026-10-06

### Added

- BIP39 Mnemonic Converter (`iancoleman.io/bip39`) under Cryptocurrency, in a new **Wallet & Key Tools** subcategory. Confirmed reachable (`200`) before adding.
- New subcategory `Wallet & Key Tools` in the Cryptocurrency panel, placed after Block Explorers; the tool fit none of the existing groups.

Cryptocurrency goes 11 to 12, subcategories 45 to 46, and the total to 173 resources.

## v2.1.10 — 2026-10-06

### Added

- VIN Decoder (`www.vindecoder.net`) under OSINT & People → Vehicles, alongside Vincario. Dropped at v2.0.1 as unreachable; it answers again (`200`, redirects to `www`), confirmed before adding.

OSINT & People goes 11 to 12, and the total to 172 resources.

### Changed

- README link-status note on `vindecoder.net` updated to record that the host is reachable again.

## v2.1.9 — 2026-10-06

### Removed

- INcite / ECWS (`mycourts.in.gov`) from Indiana → Courts & Case Records.

Indiana goes 13 to 12, and the total back to 171 resources.

## v2.1.8 — 2026-10-06

### Added

- TRM Labs (`my.trmlabs.com`) under Cryptocurrency → Investigation Platforms, alongside the Chainalysis entries. Credentialed vendor portal, so it was not included in the automated reachability probe.

Cryptocurrency goes 10 to 11, and the total to 172 resources.

## v2.1.7 — 2026-09-28

### Added

- Footer link to the source repository, so anyone viewing the page can reach `index.html` and save their own copy. Opens in a new tab with `rel="noopener"`.

## v2.1.6 — 2026-09-28

### Added

- IR Kit (`github.com/CyberByteIR/IR_KIT`) under Forensic Tools → Open-Source Forensic Tools, marked as an author favorite. Confirmed publicly reachable before adding, since the dashboard is a public page.

Forensic Tools goes 21 to 22, favorites 13 to 14, and the total to 171 resources.

## v2.1.5 — 2026-09-28

### Added

- Gold star marking the author's favorites on 13 entries: IPinfo.io, ProxyCheck.io, URLScan.io, CentralOps Network Tools, Email Header Analyzer (MHA), Wireshark OUI Lookup, OSINT Industries, VirusTotal, Ransomware.live, RansomLook, Mempool, SEARCH ISP List and CyberChef. The star replaces the standard dot on the same 5px footprint, so names stay aligned and row heights are unchanged.
- Footer legend reading "★ author's favorite", plus a tooltip on each star, so the marker explains itself.

### Changed

- USSS NCFI / FPR moved from Training & Certs → Law Enforcement Academies to LE Databases → Federal & Fusion Portals. LE Databases goes 12 to 13, Training & Certs 22 to 21; the total stays 170.

## v2.1.4 — 2026-09-28

### Changed

- CentralOps Network Tools and MXToolbox Network Tools moved from Network & Infra → IP Lookup & Geolocation to Network & Infra → Domain, URL & Site Analysis. That subgroup goes 6 to 8; IP Lookup & Geolocation goes 6 to 4. Network & Infra stays at 34.

### Removed

- RansomWatch (`ransomwatch.telemetry.ltd`).
- Ransomware.live – Clop group page.

Leak Site Trackers goes 4 to 2 and the Ransomware panel 8 to 6. Total is now 170 resources.

## v2.1.3 — 2026-09-28

### Fixed

- Mobile layout, via a single `@media (max-width: 680px)` block. The page remains one self-contained HTML file.
  - Search field was 46px wide on a 375px screen — the wrapped pill rows starved the flex row. The bar now stacks, giving the field the full width (347px at 375px).
  - Search font raised to 16px so iOS Safari no longer zooms the page on focus.
  - Filter pills changed from four wrapped rows (94px) to one horizontally scrollable row (27px).
  - Footer is no longer sticky on phones, where it permanently cost 54px of an 812px viewport.
  - Touch targets enlarged: link rows 28px to 38px, roomier category headers.
  - Net effect: 83px of vertical space recovered above the fold at 375px.

### Added

- `viewport-fit=cover` with `env(safe-area-inset-*)` padding for notched phones, and `text-size-adjust: 100%` to prevent mobile text inflation.

Desktop rendering is unchanged above 680px; 768px tablets keep the desktop layout.

## v2.1.2 — 2026-09-28

### Added

- Take It Down (NCMEC / FTC) under OSINT & People → People & Identity — hash-based removal of minors' intimate images.
- CISA Learning under Training & Certs → Forensics & IR Training — free federal cyber training, replacing the decommissioned FedVTE.

Both verified reachable at time of addition. Total is now 172 resources.

## v2.1.1 — 2026-09-28

### Changed

- Reference & Misc now sits before Training & Certs in the panel and pill order.
- Added 10px separation between columns and between stacked panels, with a 10px inset from the viewport edge. The grid background moved from `--border` to `--bg` so the widened gaps read as space rather than thick dividers, and panels gained a `1px solid var(--border)` outline to keep their edges defined.

### Fixed

- Footer no longer forces horizontal page scroll on narrow screens. It was a non-wrapping flex row, pushed past the viewport by the version badge added in v2.0.1; it now wraps. Verified zero horizontal overflow at 420, 700, 1000 and 1900px.

## v2.1.0 — 2026-09-28

### Added

- Text filter now matches category and subcategory headers, not just link names. Searching a category header (e.g. `legal process`) reveals that whole panel; searching a subcategory header (e.g. `block explorers`) reveals that whole group.
- Panels with no remaining matches hide themselves during a search so the column layout stays packed.

### Changed

- Category order is now Network & Infra, Malware & Threat Intel, Ransomware, Cryptocurrency, OSINT & People, LE Databases, Legal Process, Mobile & Device, Forensic Tools, Training & Certs, Reference & Misc, Indiana. Filter pills follow the same order.
- Layout switched from CSS grid to CSS multi-column with `break-inside: avoid`, so panels stack and pack vertically instead of every panel in a row being padded to the height of the tallest one. Measured at 1900px: 5 columns of 1169–1364px, total page height 1366px.

### Fixed

- `.link-list` max-height returned to 2000px (from 6000px). The tallest list is 1125px, so the oversized value made most of the 0.25s collapse transition produce no visible movement.

## v2.0.1 — 2026-09-28

### Added

- Two-level taxonomy: 45 named subcategory groups inside the 12 category panels.
- Subgroup headers hide themselves automatically when the text filter removes every link in the group.
- DFIR Dominican (`dfirdominican.com`) under Training & Certs → Forensics & IR Training.
- Inline version marker: `<meta name="version">` in the head and a version badge in the footer.
- `CHANGELOG.md`.

### Changed

- Restructured 11 categories into 12: Investigations split into **Legal Process** and **LE Databases**; Social Media folded into **OSINT & People**; threat-intel platforms moved into **Malware & Threat Intel**; TraX moved to **Mobile & Device**; NIST NSRL moved to **Malware & Threat Intel**; IntelTechniques moved to **OSINT & People**.
- `applyFilters()` now tracks per-subgroup visibility; `.link-list` max-height raised to 6000px.
- Full link audit of all URLs (automated HTTP probe, redirects followed). Updated to canonical targets: InfraGard → `infragard.fbi.gov`, EchoTrail → `echotrail.io`, ZetX TraX → `trax.lexisnexisrisk.com`, XDA → `xdaforums.com`, Objective-See Mac malware → GitHub, USSS NCFI → `ncfi.usss.gov/fpr/`, X-Ways → public `x-ways.net/forensics/` page.
- Professor Messer courses updated from retired exam versions to Security+ `SY0-701` and Network+ `N10-009`.
- VIN decoder replaced: `vindecoder.net` no longer answers on port 80 or 443 → Vincario (`vincario.com`).
- README rewritten with the subcategory table and a Link status section.

### Known issues

- Field Search (NLECTC) — `justnet.org` serves an expired TLS certificate; browsers will show a warning.
- IP Quality Score and IPLogger resolve to `0.0.0.0` on filtered DNS resolvers; reachable from unfiltered networks.
- Meta / Facebook LE Portal cannot be verified by automated probe.
