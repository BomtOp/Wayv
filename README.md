# Wayv

Hackathon prep for the Yugmora Hackathon (Serverpod + Flutter). Built before
the tracks are announced, so only the parts that survive any track are here.

| Package | What it is | Runs in |
| --- | --- | --- |
| `packages/wayv_matching` | Matching engine, backup matching, cost-share fares, reliability score. Pure Dart. | Serverpod server (and Flutter, if needed) |
| `packages/wayv_theme` | Design system from the master brief: tokens, type, theme, components. | Flutter app |

## Using them in the App Studio project

Create the Serverpod project in App Studio (it makes `wayv_server`,
`wayv_client` and `wayv_flutter`), put it next to `packages/`, then add path
dependencies:

```yaml
# wayv_server/pubspec.yaml
dependencies:
  wayv_matching:
    path: ../packages/wayv_matching

# wayv_flutter/pubspec.yaml
dependencies:
  wayv_theme:
    path: ../packages/wayv_theme
```

In the Flutter app: `MaterialApp(theme: buildWayvTheme(), ...)`.

## Checks

```sh
cd packages/wayv_matching && dart test      # 25 tests, incl. the brief's 8 scenarios
cd packages/wayv_theme && flutter test      # 8 tests + gallery golden
```

`packages/wayv_theme/test/goldens/gallery.png` is a rendered preview of the
components.
