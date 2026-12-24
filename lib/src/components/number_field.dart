import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../theme.dart';
import '../tokens/spacing.dart';

/// A labeled field for typing a number, with an optional error line.
///
/// Accepts digits, one decimal separator (either `.` or `,`) and a leading
/// minus sign when [allowNegative] is true. Parsing is left to the app,
/// which knows the user's locale.
class SerenityNumberField extends StatefulWidget {
  const SerenityNumberField({
    super.key,
    required this.label,
    required this.controller,
    this.onChanged,
    this.errorText,
    this.allowNegative = true,
    this.autofocus = false,
  });

  final String label;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final String? errorText;
  final bool allowNegative;
  final bool autofocus;

  @override
  State<SerenityNumberField> createState() => _SerenityNumberFieldState();
}

class _SerenityNumberFieldState extends State<SerenityNumberField> {
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = SerenityTheme.of(context);
    final c = theme.colors;
    final hasError = widget.errorText != null;
    final borderColor = hasError
        ? c.danger
        : (_focus.hasFocus ? c.focus : c.outline);
    final pattern = widget.allowNegative
        ? r'^-?\d*[.,]?\d*$'
        : r'^\d*[.,]?\d*$';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(
          child: Text(
            widget.label,
            style: theme.typography.caption.copyWith(color: c.onSurfaceMuted),
          ),
        ),
        const SizedBox(height: SerenitySpacing.xs),
        Semantics(
          container: true,
          textField: true,
          label: widget.label,
          hint: widget.errorText,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _focus.requestFocus,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(SerenityRadius.m),
                  border: Border.all(
                    color: borderColor,
                    width: _focus.hasFocus || hasError ? 2 : 1,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: SerenitySpacing.m,
                    vertical: SerenitySpacing.m,
                  ),
                  child: EditableText(
                    controller: widget.controller,
                    focusNode: _focus,
                    autofocus: widget.autofocus,
                    style: theme.typography.display.copyWith(
                      color: c.onSurface,
                      fontSize: 28,
                    ),
                    cursorColor: c.focus,
                    backgroundCursorColor: c.outline,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                      signed: widget.allowNegative,
                    ),
                    inputFormatters: [_WholeValueFormatter(RegExp(pattern))],
                    onChanged: widget.onChanged,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: SerenitySpacing.xs),
          Semantics(
            liveRegion: true,
            child: Text(
              widget.errorText!,
              style: theme.typography.caption.copyWith(color: c.danger),
            ),
          ),
        ],
      ],
    );
  }
}

/// Keeps the previous text when an edit would make the value invalid,
/// instead of stripping characters one by one.
class _WholeValueFormatter extends TextInputFormatter {
  _WholeValueFormatter(this._valid);

  final RegExp _valid;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) => _valid.hasMatch(newValue.text) ? newValue : oldValue;
}
