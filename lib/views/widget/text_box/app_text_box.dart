import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vlr/services/input_decoration.dart';
import 'package:vlr/services/theme.dart';

class AppTextFieldWithHeading extends StatefulWidget {
  final TextEditingController controller;
  final String? heading;
  final Widget? headingWidget;

  // New label property
  final String? labelText;

  final String? hindText;
  final TextStyle? hintStyle;
  final String? prefixText;
  final TextStyle? prefixStyle;
  final Widget? preFixWidget;
  final TextInputType? keyboardType;
  final Widget? suffix;
  final FormFieldValidator<String>? validator;
  final bool obscureText;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;
  final bool isRequired;
  final bool readOnly;
  final Color? borderColor;
  final double? borderWidth;
  final Color? bgColor;
  final VoidCallback? onTap;
  final double borderRadius;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;

  const AppTextFieldWithHeading({
    super.key,
    required this.controller,
    this.hindText,
    this.hintStyle,
    this.validator,
    this.heading,
    this.headingWidget,
    this.labelText,
    this.keyboardType,
    this.suffix,
    this.prefixText,
    this.prefixStyle,
    this.obscureText = false,
    this.inputFormatters,
    this.maxLines,
    this.preFixWidget,
    this.isRequired = false,
    this.readOnly = false,
    this.borderColor,
    this.borderWidth,
    this.bgColor,
    this.onTap,
    this.onChanged,
    this.borderRadius = 12.0,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  @override
  State<AppTextFieldWithHeading> createState() =>
      _AppTextFieldWithHeadingState();
}

class _AppTextFieldWithHeadingState extends State<AppTextFieldWithHeading> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final bool hasLabel =
        widget.labelText != null && widget.labelText!.trim().isNotEmpty;

    // Hide heading whenever labelText is provided.
    final bool showHeading =
        !hasLabel && (widget.heading != null || widget.headingWidget != null);

    final hintStyleLocal = widget.hintStyle ??
        theme.textTheme.bodyMedium?.copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: context.greyText,
          letterSpacing: 0,
        );

    final inputStyle = theme.textTheme.bodyMedium?.copyWith(
      fontSize: 14,
      color: colorScheme.onSurface,
    );

    final prefixStyleLocal = widget.prefixStyle ??
        theme.textTheme.bodyMedium?.copyWith(
          fontSize: 14,
          color: colorScheme.onSurface,
        );

    final int effectiveMaxLines =
        widget.obscureText ? 1 : (widget.maxLines ?? 1);

    final Widget? suffixWidget = widget.suffix ??
        (widget.obscureText
            ? IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                tooltip: _obscure ? 'Show password' : 'Hide password',
                icon: Icon(
                  _obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: colorScheme.onSurface.withValues(alpha: 0.65),
                  size: 21,
                ),
                onPressed: () {
                  setState(() {
                    _obscure = !_obscure;
                  });
                },
              )
            : null);

    // Label with required indicator.
    final Widget? fieldLabel = hasLabel
        ? Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: widget.labelText,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: context.greyText,
                  ),
                ),
                if (widget.isRequired)
                  TextSpan(
                    text: ' *',
                    style: TextStyle(
                      color: colorScheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          )
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Show heading only when labelText is not provided.
        if (showHeading) ...[
          Row(
            children: [
              Flexible(
                child: widget.headingWidget ??
                    Text(
                      widget.heading!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
              ),
              if (widget.isRequired)
                Text(
                  ' *',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.error,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 7),
        ],

        TextFormField(
          controller: widget.controller,
          textInputAction: widget.textInputAction ?? TextInputAction.next,
          onFieldSubmitted: widget.onFieldSubmitted,
          onTap: widget.onTap,
          keyboardType: widget.keyboardType,
          obscureText: _obscure,
          inputFormatters: widget.inputFormatters,
          maxLines: effectiveMaxLines,
          readOnly: widget.readOnly,
          onChanged: widget.onChanged,
          style: inputStyle,
          cursorColor: colorScheme.primary,
          decoration: CustomDecoration.inputDecoration(
            borderRadius: widget.borderRadius,
            suffix: suffixWidget,
            icon: widget.preFixWidget,
            prefixText: widget.prefixText,
            prefixStyle: prefixStyleLocal,
            bgColor: widget.bgColor ?? colorScheme.surfaceContainerHighest,
            hint: widget.hindText,
            hintStyle: hintStyleLocal,
            borderColor: widget.borderColor ?? colorScheme.outline,
            borderWidth: widget.borderWidth ?? 1.0,
            context: context,
          ).copyWith(
            label: fieldLabel,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 12,
            ),
          ),
          validator: widget.validator,
        ),
      ],
    );
  }
}
