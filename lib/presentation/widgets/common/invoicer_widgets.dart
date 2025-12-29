import 'package:flutter/material.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/constants/app_constants.dart';

class InvoicerButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final Widget? icon;
  final bool fullWidth;
  final bool isSecondary;
  final Color? borderColor;
  final double? fontSize;
  final EdgeInsets? padding;

  const InvoicerButton({
    super.key,
    required this.label,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.icon,
    this.fullWidth = true,
    this.isSecondary = false,
    this.borderColor,
    this.fontSize,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final ButtonStyle style = ElevatedButton.styleFrom(
      backgroundColor:
          backgroundColor ??
          (isSecondary ? Colors.white : AppDesignTokens.primary),
      foregroundColor:
          textColor ??
          (isSecondary ? AppDesignTokens.textPrimary : Colors.black),
      elevation: 0,
      padding: padding ?? const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDesignTokens.radiusMd),
        side: borderColor != null
            ? BorderSide(color: borderColor!)
            : (isSecondary
                  ? const BorderSide(color: AppDesignTokens.divider)
                  : BorderSide.none),
      ),
    );

    Widget content = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
      children: [
        if (icon != null) ...[icon!, const SizedBox(width: 12)],
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: fontSize ?? AppTypography.body,
            letterSpacing: -0.2,
          ),
        ),
      ],
    );

    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: ElevatedButton(onPressed: onPressed, style: style, child: content),
    );
  }
}

class InvoicerTextField extends StatelessWidget {
  final String label;
  final String? hintText;
  final bool isPassword;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final TextInputType keyboardType;

  const InvoicerTextField({
    super.key,
    required this.label,
    this.hintText,
    this.isPassword = false,
    this.controller,
    this.suffixIcon,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: AppTypography.label,
            color: AppDesignTokens.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: isPassword,
          keyboardType: keyboardType,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: AppTypography.body,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              color: AppDesignTokens.textSecondary.withOpacity(0.4),
              fontSize: AppTypography.body,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            suffixIcon: suffixIcon,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDesignTokens.radiusMd),
              borderSide: const BorderSide(color: AppDesignTokens.divider),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDesignTokens.radiusMd),
              borderSide: const BorderSide(
                color: AppDesignTokens.primary,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
