import 'package:flutter/material.dart';
import '../theme/design_tokens.dart';

class AppColors {
  static const Color primary = AppDesignTokens.primary;
  static const Color background = AppDesignTokens.background;
  static const Color surface = AppDesignTokens.surface;
  static const Color textPrimary = AppDesignTokens.textPrimary;
  static const Color textSecondary = AppDesignTokens.textSecondary;
  static const Color success = AppDesignTokens.success;
  static const Color danger = AppDesignTokens.danger;
  static const Color warning = AppDesignTokens.warning;
  static const Color info = AppDesignTokens.info;

  static const Color successLight = AppDesignTokens.successLight;
  static const Color dangerLight = AppDesignTokens.dangerLight;
  static const Color warningLight = AppDesignTokens.warningLight;
  static const Color infoLight = AppDesignTokens.infoLight;

  static const Color divider = AppDesignTokens.divider;
  static const Color placeholder = Color(0xFFD1D5DB);
}

class AppSpacing {
  static const double xs = AppDesignTokens.xs;
  static const double sm = AppDesignTokens.sm;
  static const double md = AppDesignTokens.md;
  static const double lg = AppDesignTokens.lg;
  static const double xl = AppDesignTokens.xl;
  static const double xxl = AppDesignTokens.xxl;

  static const double borderRadius = AppDesignTokens.radiusMd;
  static const double componentPadding = AppDesignTokens.md;
}

class AppTypography {
  static const double display = AppDesignTokens.fontDisplay;
  static const double title = AppDesignTokens.fontTitle;
  static const double header = AppDesignTokens.fontHeader;
  static const double body = AppDesignTokens.fontBody;
  static const double label = AppDesignTokens.fontLabel;
  static const double tiny = AppDesignTokens.fontTiny;
}

class AppConstants {
  static const String appName = 'Invoicey';
  static const String tagline = 'Invoices, quotes and receipts in seconds.';
}
