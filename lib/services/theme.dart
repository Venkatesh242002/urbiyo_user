import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

// =========================================================
// URBIYO BRAND COLORS
// Keep only colors required by the salon & beauty marketplace.
// =========================================================

const Color primaryOrange = Color(0xFFC2410C);
const Color darkOrange = Color(0xFF9A3412);
const Color softOrange = Color(0xFFFFEDD5);
const Color paleCream = Color(0xFFFFF7ED);
const Color navyColor = Color(0xFF172033);
const Color amberColor = Color(0xFFF59E0B);

// Semantic colors shared by orders, payments, forms and support.
const Color successBase = Color(0xFF15803D);
const Color warningBase = Color(0xFFD97706);
const Color errorBase = Color(0xFFDC2626);
const Color infoBase = Color(0xFF1D4ED8);
const Color black = Colors.black;
const Color white = Colors.white;

// =========================================================
// THEME-AWARE COLORS AND DECORATIONS
// Usage: color: context.primaryColor
// =========================================================

extension AppThemeColors on BuildContext {
  bool get isDarkTheme => Theme.of(this).brightness == Brightness.dark;

  // Brand
  Color get primaryColor =>
      isDarkTheme ? const Color(0xFFFB923C) : primaryOrange;

  Color get primaryColorDark =>
      isDarkTheme ? const Color(0xFFFDBA74) : darkOrange;

  Color get primaryColorLight =>
      isDarkTheme ? const Color(0xFF4A2818) : softOrange;

  // Backgrounds and surfaces
  Color get appBackground => isDarkTheme ? const Color(0xFF0F172A) : paleCream;

  Color get surfaceColor =>
      isDarkTheme ? const Color(0xFF172033) : Colors.white;

  Color get cardColor => isDarkTheme ? const Color(0xFF1E293B) : Colors.white;

  Color get inputBackgroundColor =>
      isDarkTheme ? const Color(0xFF263449) : const Color(0xFFFFFBF7);

  Color get borderColor =>
      isDarkTheme ? const Color(0xFF334155) : const Color(0xFFE5E7EB);

  Color get dividerColor => borderColor;

  // Text
  Color get textPrimary => isDarkTheme ? const Color(0xFFF8FAFC) : navyColor;

  Color get textSecondary =>
      isDarkTheme ? const Color(0xFFCBD5E1) : const Color(0xFF64748B);

  Color get textHint =>
      isDarkTheme ? const Color(0xFF94A3B8) : const Color(0xFF94A3B8);

  // Commerce
  Color get ratingColor => isDarkTheme ? const Color(0xFFFBBF24) : amberColor;

  Color get discountColor => errorColor;

  // Status colors: reuse these for order, payment and support states.
  Color get successColor => isDarkTheme ? const Color(0xFF4ADE80) : successBase;

  Color get successBackground =>
      isDarkTheme ? const Color(0xFF123524) : const Color(0xFFDCFCE7);

  Color get warningColor => isDarkTheme ? const Color(0xFFFBBF24) : warningBase;

  Color get warningBackground =>
      isDarkTheme ? const Color(0xFF3B2A12) : const Color(0xFFFEF3C7);

  Color get errorColor => isDarkTheme ? const Color(0xFFF87171) : errorBase;

  Color get errorBackground =>
      isDarkTheme ? const Color(0xFF3F171B) : const Color(0xFFFEE2E2);

  Color get infoColor => isDarkTheme ? const Color(0xFF60A5FA) : infoBase;

  Color get infoBackground =>
      isDarkTheme ? const Color(0xFF172B4D) : const Color(0xFFDBEAFE);

  // Loading placeholders
  Color get shimmerBase =>
      isDarkTheme ? const Color(0xFF263449) : const Color(0xFFEAECEF);

  Color get shimmerHighlight =>
      isDarkTheme ? const Color(0xFF334155) : const Color(0xFFF7F8FA);

  Color get greyTheme =>
      isDarkTheme ? const Color(0xFF94A3B8) : const Color(0xFF8A9099);

  Color get greyText =>
      isDarkTheme ? const Color(0xFF94A3B8) : const Color(0xFF687282);

  Color get blackTheme => isDarkTheme ? white : black;

  // Inverse theme color; not the text color
  // for a purple gradient button.
  Color get whiteTheme => isDarkTheme ? black : white;

  // Reusable card decoration
  BoxDecoration get containerDecoration => BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
        boxShadow: isDarkTheme
            ? const []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      );

  BoxDecoration get outlinedContainerDecoration => BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      );

  BoxDecoration get successDecoration => BoxDecoration(
        color: successBackground,
        borderRadius: BorderRadius.circular(10),
      );

  BoxDecoration get pendingDecoration => BoxDecoration(
        color: warningBackground,
        borderRadius: BorderRadius.circular(10),
      );

  BoxDecoration get failedDecoration => BoxDecoration(
        color: errorBackground,
        borderRadius: BorderRadius.circular(10),
      );

  BoxDecoration get infoDecoration => BoxDecoration(
        color: infoBackground,
        borderRadius: BorderRadius.circular(10),
      );

  // =======================================================
  // BUTTON GRADIENT
  // =======================================================

  LinearGradient get buttonGradient => isDarkTheme
      ? const LinearGradient(
          colors: [
            Color(0xFFF97316),
            Color(0xFFFB923C),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        )
      : const LinearGradient(
          colors: [
            Color(0xFFEA580C),
            primaryOrange,
            darkOrange,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        );
}

// =========================================================
// MATERIAL SWATCH — LEGACY COMPATIBILITY
// Prefer Theme.of(context).colorScheme in new widgets.
// =========================================================

const Map<int, Color> urbiyoOrangeSwatch = <int, Color>{
  50: Color(0xFFFFF7ED),
  100: Color(0xFFFFEDD5),
  200: Color(0xFFFED7AA),
  300: Color(0xFFFDBA74),
  400: Color(0xFFFB923C),
  500: Color(0xFFC2410C),
  600: Color(0xFF9A3412),
  700: Color(0xFF7C2D12),
  800: Color(0xFF65240F),
  900: Color(0xFF431407),
};

const MaterialColor urbiyoMaterialSwatch = MaterialColor(
  0xFFC2410C,
  urbiyoOrangeSwatch,
);

// =========================================================
// MATERIAL THEMES
// Use with MaterialApp (not GetMaterialApp).
// Fonts: Manrope for headings/titles, Inter for body and UI text.
// =========================================================

class CustomTheme {
  CustomTheme._();

  static final ThemeData light = _buildTheme(Brightness.light);
  static final ThemeData dark = _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;

    // Core Urbiyo palette, adapted for accessible light and dark surfaces.
    final Color primary = isDark ? const Color(0xFFFB923C) : primaryOrange;
    final Color onPrimary = isDark ? navyColor : Colors.white;
    final Color background = isDark ? const Color(0xFF0F172A) : paleCream;
    final Color surface = isDark ? const Color(0xFF172033) : Colors.white;
    final Color card = isDark ? const Color(0xFF1E293B) : Colors.white;
    final Color inputFill =
        isDark ? const Color(0xFF263449) : const Color(0xFFFFFBF7);
    final Color border =
        isDark ? const Color(0xFF334155) : const Color(0xFFE5E7EB);
    final Color primaryText = isDark ? const Color(0xFFF8FAFC) : navyColor;
    final Color secondaryText =
        isDark ? const Color(0xFFCBD5E1) : const Color(0xFF64748B);
    final Color mutedText =
        isDark ? const Color(0xFF94A3B8) : const Color(0xFF8A9099);
    final Color secondary = isDark ? const Color(0xFFFBBF24) : amberColor;
    final Color error = isDark ? const Color(0xFFF87171) : errorBase;

    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: primaryOrange,
      brightness: brightness,
    ).copyWith(
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer:
          isDark ? const Color(0xFF4A2818) : const Color(0xFFFFEDD5),
      onPrimaryContainer:
          isDark ? const Color(0xFFFFEDD5) : const Color(0xFF7C2D12),
      secondary: secondary,
      onSecondary: navyColor,
      surface: surface,
      onSurface: primaryText,
      onSurfaceVariant: secondaryText,
      error: error,
      onError: Colors.white,
      outline: border,
      outlineVariant: border,
      surfaceContainerHighest: card,
    );

    // Inter is the default family for general UI and body copy.
    // Heading and title styles below explicitly use Manrope.
    final TextTheme baseTextTheme = GoogleFonts.interTextTheme(
      ThemeData(
        brightness: brightness,
        useMaterial3: true,
      ).textTheme,
    ).apply(
      bodyColor: primaryText,
      displayColor: primaryText,
    );

    TextStyle interStyle({
      required double size,
      required FontWeight weight,
      Color? color,
      double? height,
      double? letterSpacing,
    }) =>
        GoogleFonts.inter(
          fontSize: size,
          fontWeight: weight,
          color: color ?? primaryText,
          height: height,
          letterSpacing: letterSpacing,
        );

    TextStyle manropeStyle({
      required double size,
      required FontWeight weight,
      Color? color,
      double? height,
      double? letterSpacing,
    }) =>
        GoogleFonts.manrope(
          fontSize: size,
          fontWeight: weight,
          color: color ?? primaryText,
          height: height,
          letterSpacing: letterSpacing,
        );

    final TextTheme textTheme = baseTextTheme.copyWith(
      // Display and page headings — Manrope.
      displayLarge: manropeStyle(
        size: 32,
        weight: FontWeight.w800,
        height: 1.18,
        letterSpacing: -0.7,
      ),
      displayMedium: manropeStyle(
        size: 28,
        weight: FontWeight.w800,
        height: 1.2,
        letterSpacing: -0.5,
      ),
      displaySmall: manropeStyle(
        size: 24,
        weight: FontWeight.w700,
        height: 1.22,
        letterSpacing: -0.3,
      ),
      headlineLarge: manropeStyle(
        size: 24,
        weight: FontWeight.w800,
        height: 1.25,
      ),
      headlineMedium: manropeStyle(
        size: 21,
        weight: FontWeight.w700,
        height: 1.25,
      ),
      headlineSmall: manropeStyle(
        size: 18,
        weight: FontWeight.w700,
        height: 1.3,
      ),
      // Card, product and section titles — Manrope.
      titleLarge: manropeStyle(
        size: 18,
        weight: FontWeight.w700,
        height: 1.3,
      ),
      titleMedium: manropeStyle(
        size: 16,
        weight: FontWeight.w700,
        height: 1.3,
      ),
      titleSmall: manropeStyle(
        size: 14,
        weight: FontWeight.w600,
        height: 1.3,
      ),
      // Descriptions, product details and body copy — Inter.
      bodyLarge: interStyle(
        size: 16,
        weight: FontWeight.w500,
        height: 1.5,
      ),
      bodyMedium: interStyle(
        size: 14,
        weight: FontWeight.w400,
        height: 1.5,
      ),
      bodySmall: interStyle(
        size: 12,
        weight: FontWeight.w400,
        color: secondaryText,
        height: 1.45,
      ),
      // Buttons, tabs, labels and metadata — Inter.
      labelLarge: interStyle(
        size: 14,
        weight: FontWeight.w600,
        height: 1.2,
      ),
      labelMedium: interStyle(
        size: 12,
        weight: FontWeight.w500,
        color: secondaryText,
        height: 1.2,
      ),
      labelSmall: interStyle(
        size: 11,
        weight: FontWeight.w500,
        color: secondaryText,
        height: 1.2,
      ),
    );

    final BorderRadius buttonRadius = BorderRadius.circular(12);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      primaryColor: primary,
      primaryColorLight: softOrange,
      primaryColorDark: darkOrange,
      primarySwatch: urbiyoMaterialSwatch,
      scaffoldBackgroundColor: background,
      canvasColor: surface,
      cardColor: card,
      dividerColor: border,
      shadowColor: Colors.black.withValues(alpha: isDark ? 0.20 : 0.05),
      splashColor: primary.withValues(alpha: 0.08),
      highlightColor: primary.withValues(alpha: 0.04),
      hintColor: mutedText,
      fontFamily: GoogleFonts.inter().fontFamily,
      textTheme: textTheme,
      primaryTextTheme: GoogleFonts.manropeTextTheme(
        ThemeData(
          brightness: brightness,
          useMaterial3: true,
        ).primaryTextTheme,
      ).apply(
        bodyColor: onPrimary,
        displayColor: onPrimary,
      ),

      // App bar and system bars.
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: primaryText,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        iconTheme: IconThemeData(color: primaryText, size: 23),
        actionsIconTheme: IconThemeData(color: primaryText, size: 23),
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: primaryText,
          fontWeight: FontWeight.w700,
        ),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: background,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
          statusBarBrightness: brightness,
          systemNavigationBarColor: background,
          systemNavigationBarIconBrightness:
              isDark ? Brightness.light : Brightness.dark,
        ),
      ),

      // Cards, dividers and icons.
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: border),
        ),
      ),
      iconTheme: IconThemeData(color: primaryText, size: 22),
      primaryIconTheme: IconThemeData(color: primaryText, size: 22),
      dividerTheme: DividerThemeData(
        color: border,
        thickness: 1,
        space: 1,
      ),

      // Text fields and form controls.
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: inputFill,
        hintStyle: textTheme.bodyMedium?.copyWith(color: mutedText),
        labelStyle: textTheme.bodyMedium?.copyWith(color: secondaryText),
        floatingLabelStyle: textTheme.bodyMedium?.copyWith(
          color: primary,
          fontWeight: FontWeight.w600,
        ),
        errorStyle: textTheme.bodySmall?.copyWith(color: error),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: buttonRadius,
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: buttonRadius,
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: buttonRadius,
          borderSide: BorderSide(color: primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: buttonRadius,
          borderSide: BorderSide(color: error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: buttonRadius,
          borderSide: BorderSide(color: error, width: 1.5),
        ),
      ),

      // Buttons.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          disabledBackgroundColor:
              isDark ? const Color(0xFF4B3B32) : const Color(0xFFF3D5C5),
          disabledForegroundColor: mutedText,
          elevation: 0,
          minimumSize: const Size.fromHeight(48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: textTheme.labelLarge?.copyWith(color: onPrimary),
          shape: RoundedRectangleBorder(borderRadius: buttonRadius),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          disabledBackgroundColor:
              isDark ? const Color(0xFF4B3B32) : const Color(0xFFF3D5C5),
          disabledForegroundColor: mutedText,
          minimumSize: const Size.fromHeight(48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: textTheme.labelLarge?.copyWith(color: onPrimary),
          shape: RoundedRectangleBorder(borderRadius: buttonRadius),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          side: BorderSide(color: primary),
          minimumSize: const Size.fromHeight(48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(borderRadius: buttonRadius),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: primaryText),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: onPrimary,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),

      // Chips, selection controls and sliders.
      chipTheme: ChipThemeData(
        backgroundColor: isDark ? inputFill : softOrange,
        selectedColor: primary.withValues(alpha: 0.14),
        disabledColor: card,
        labelStyle: textTheme.labelMedium!.copyWith(color: primaryText),
        secondaryLabelStyle: textTheme.labelMedium!,
        side: BorderSide(color: border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
          return states.contains(WidgetState.selected) ? primary : null;
        }),
        checkColor: const WidgetStatePropertyAll<Color>(Colors.white),
        side: BorderSide(color: border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
          return states.contains(WidgetState.selected) ? primary : mutedText;
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return mutedText;
        }),
        trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
          return states.contains(WidgetState.selected) ? primary : border;
        }),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: primary,
        inactiveTrackColor: border,
        thumbColor: primary,
        overlayColor: primary.withValues(alpha: 0.12),
        valueIndicatorColor: darkOrange,
        valueIndicatorTextStyle: textTheme.labelMedium?.copyWith(
          color: Colors.white,
        ),
      ),

      // Navigation, tabs, drawers and list rows.
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primary,
        unselectedItemColor: secondaryText,
        selectedLabelStyle: textTheme.labelSmall?.copyWith(
          color: primary,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: textTheme.labelSmall,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: primary.withValues(alpha: 0.12),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
          final bool selected = states.contains(WidgetState.selected);
          return textTheme.labelSmall?.copyWith(
            color: selected ? primary : secondaryText,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          );
        }),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: primary,
        unselectedLabelColor: secondaryText,
        labelStyle: textTheme.labelLarge,
        unselectedLabelStyle: textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w500,
        ),
        indicatorColor: primary,
        dividerColor: border,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: primary,
        textColor: primaryText,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        titleTextStyle: textTheme.titleMedium,
        subtitleTextStyle: textTheme.bodySmall,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(right: Radius.circular(18)),
        ),
      ),

      // Dialogs, sheets, menus and messages.
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        modalBackgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: surface,
        surfaceTintColor: Colors.transparent,
        textStyle: textTheme.bodyMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: border),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? const Color(0xFF243247) : navyColor,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: Colors.white),
        actionTextColor: isDark ? const Color(0xFFFDBA74) : softOrange,
        behavior: SnackBarBehavior.floating,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: isDark ? card : navyColor,
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: textTheme.labelSmall?.copyWith(color: Colors.white),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll<Color>(
          primary.withValues(alpha: 0.45),
        ),
        radius: const Radius.circular(10),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primary,
        linearTrackColor: border,
        circularTrackColor: border,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: primary,
        selectionColor: primary.withValues(alpha: 0.20),
        selectionHandleColor: primary,
      ),
    );
  }
}
