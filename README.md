# serenity_ui

> **Moved to [serenityapps/kit](https://github.com/serenityapps/kit/tree/main/packages/serenity_ui) (`packages/serenity_ui`).**
> Development continues there, with history kept. This repo is no longer updated and will be archived; old SHAs
> stay fetchable, so existing pins keep resolving. Depend on the kit instead:
> `serenity_ui: {git: {url: https://github.com/serenityapps/kit, ref: <kit main SHA>, path: packages/serenity_ui}}`

The shared design system for every [serenityapps](https://github.com/serenityapps) app:
color, type and spacing tokens, a theme that follows the system's light, dark
and high-contrast settings, and accessible components. Built on Flutter's
widgets layer, with no Material or Cupertino dependency.

> Utility apps that just work. Free, open source (Apache 2.0), no ads,
> no tracking and no account.

## Use it in an app
```yaml
dependencies:
  serenity_ui:
    git:
      url: https://github.com/serenityapps/design-system
      ref: <commit sha>
```

```dart
import 'package:serenity_ui/serenity_ui.dart';

void main() => runApp(
  SerenityApp(
    title: 'Units',
    home: SerenityScaffold(
      title: 'Units',
      body: SerenityButton(label: 'Convert', onPressed: () {}),
    ),
  ),
);
```

## What's in v0.1
- Tokens: `SerenityColors` (light, dark, high contrast light and dark), `SerenityTypography`, `SerenitySpacing`, `SerenityRadius`.
- `SerenityApp`, `SerenityTheme`, `SerenityScaffold`, `SerenityButton`, `SerenityListTile`.

## Accessibility guarantees (tested in CI)
- Text roles reach 4.5:1 contrast (7:1 in high contrast); focus ring and outlines 3:1.
- Touch targets at least 48 x 48; every control has a screen-reader label.
- Layouts hold at 200% text size.

## License
Apache License 2.0. See [LICENSE](LICENSE).
