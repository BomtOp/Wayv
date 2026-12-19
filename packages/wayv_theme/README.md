# wayv_theme

The master brief's design system for Flutter. Screens style themselves only
through this package.

- **Tokens** (`WayvColors`, `WayvSpace`, `WayvRadius`, `WayvShadows`,
  `WayvMotion`): midnight surfaces #0B1018 / #111A27 / #172333, cyan #52E5E0,
  lime #B6F36B, text #F4F7FA / #96A5B5. 4-point spacing, one radius scale.
  The only gradient is cyan to lime, for the signature moment and progress.
- **Type** (`WayvText`): Space Grotesk display, Inter body, tabular figures
  for every number. Fonts are bundled (OFL), so nothing downloads on demo day.
- **Theme** (`buildWayvTheme()`): dark Material theme so stray Material
  widgets still match.
- **Components**: `WayvButton` (spring press, haptics, disabled while its
  request runs), `WayvCard`, `GlassPanel`, `WayvPill`, `MetricRow`,
  `SectionHeader`, `ScoreRing`, `ScoreBar`, `RollingNumber` (₹ with Indian
  grouping), `WayvSkeleton`, empty / error / success states, `WayvAsyncView`
  (loading, error with retry, empty, data), and `WayvTabShell` (the five-tab
  Home / Explore / Rides / Wallet / Profile bar).
- **Reduced motion**: every animation checks `WayvMotion.reduced` and jumps
  to its end state.

Preview: `test/goldens/gallery.png`. Regenerate with
`flutter test --update-goldens`.
