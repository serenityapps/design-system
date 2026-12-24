import 'package:flutter/widgets.dart';

import '../theme.dart';
import '../tokens/spacing.dart';

enum SerenityButtonVariant { primary, secondary }

/// Accessible button with a 48 x 48 minimum target and a visible focus ring.
class SerenityButton extends StatefulWidget {
  const SerenityButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = SerenityButtonVariant.primary,
    this.semanticLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final SerenityButtonVariant variant;

  /// Overrides [label] for screen readers when the visible text is not enough.
  final String? semanticLabel;

  @override
  State<SerenityButton> createState() => _SerenityButtonState();
}

class _SerenityButtonState extends State<SerenityButton> {
  bool _focused = false;
  bool _pressed = false;

  bool get _enabled => widget.onPressed != null;

  @override
  Widget build(BuildContext context) {
    final theme = SerenityTheme.of(context);
    final c = theme.colors;
    final primary = widget.variant == SerenityButtonVariant.primary;
    final background = primary ? c.primary : c.surface;
    final foreground = primary ? c.onPrimary : c.primary;

    return Semantics(
      container: true,
      button: true,
      enabled: _enabled,
      label: widget.semanticLabel ?? widget.label,
      excludeSemantics: true,
      onTap: widget.onPressed,
      child: FocusableActionDetector(
        enabled: _enabled,
        onShowFocusHighlight: (v) => setState(() => _focused = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onPressed?.call();
              return null;
            },
          ),
        },
        child: GestureDetector(
          onTap: widget.onPressed,
          onTapDown: _enabled ? (_) => setState(() => _pressed = true) : null,
          onTapUp: _enabled ? (_) => setState(() => _pressed = false) : null,
          onTapCancel: _enabled ? () => setState(() => _pressed = false) : null,
          child: Opacity(
            opacity: _enabled ? (_pressed ? 0.85 : 1) : 0.45,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minWidth: serenityMinTouchTarget,
                minHeight: serenityMinTouchTarget,
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(SerenityRadius.m),
                  border: Border.all(
                    color: _focused
                        ? c.focus
                        : (primary ? c.primary : c.outline),
                    width: _focused ? 3 : 1,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: SerenitySpacing.l,
                    vertical: SerenitySpacing.s,
                  ),
                  child: Center(
                    widthFactor: 1,
                    heightFactor: 1,
                    child: Text(
                      widget.label,
                      textAlign: TextAlign.center,
                      style: theme.typography.label.copyWith(color: foreground),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
