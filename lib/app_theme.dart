import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  final Color background;
  final Color surface;
  final Color cardBorder;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accent;
  final Color dividerStart;

  const AppColors({
    required this.background,
    required this.surface,
    required this.cardBorder,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accent,
    required this.dividerStart,
  });

  @override
  AppColors copyWith({
    Color? background,
    Color? surface,
    Color? cardBorder,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accent,
    Color? dividerStart,
  }) {
    return AppColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      cardBorder: cardBorder ?? this.cardBorder,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      dividerStart: dividerStart ?? this.dividerStart,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      dividerStart: Color.lerp(dividerStart, other.dividerStart, t)!,
    );
  }
}

class AppTextStyles {
  AppTextStyles._();

  static const brandLabel = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w800,
    letterSpacing: 4,
    color: Color(0xFFFF6B6B),
  );

  static const heroTitle = TextStyle(
    fontSize: 42,
    fontWeight: FontWeight.w900,
    height: 1.1,
    color: Colors.white,
    letterSpacing: -0.5,
  );

  static const heroSubtitle = TextStyle(fontSize: 16, letterSpacing: 0.5);

  static const cityName = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w900,
    color: Colors.white,
    letterSpacing: -0.3,
  );

  static const countryLabel = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );

  static const ratingBadge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.5,
  );

  static const description = TextStyle(fontSize: 13, height: 1.6);

  static const ratingValue = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );

  static const imageRating = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w800,
    color: Colors.white,
  );
}

class AppDecorations {
  AppDecorations._();

  static BoxDecoration headerGradient = const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF1A1A2E), Color(0xFF0D0D14)],
    ),
  );

  static BoxDecoration accentIconBox(Color accent) => BoxDecoration(
    color: accent.withOpacity(0.15),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: accent.withOpacity(0.3)),
  );

  static BoxDecoration cityCard(Color accent) => BoxDecoration(
    color: const Color(0xFF16161F),
    borderRadius: BorderRadius.circular(24),
    border: Border.all(color: Colors.white.withOpacity(0.06)),
    boxShadow: [
      BoxShadow(
        color: accent.withOpacity(0.12),
        blurRadius: 30,
        offset: const Offset(0, 10),
      ),
    ],
  );

  static BoxDecoration ratingBadge(Color accent) => BoxDecoration(
    color: accent.withOpacity(0.12),
    borderRadius: BorderRadius.circular(30),
    border: Border.all(color: accent.withOpacity(0.25)),
  );

  static BoxDecoration imageOverlayBadge = BoxDecoration(
    color: Colors.black.withOpacity(0.55),
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: Colors.white.withOpacity(0.1)),
  );

  static BoxDecoration imagePlaceholder(Color accent) => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [accent.withOpacity(0.3), const Color(0xFF1A1A2E)],
    ),
  );

  static Decoration imageBottomFade = const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: [0.5, 1.0],
      colors: [Colors.transparent, Color(0xFF16161F)],
    ),
  );
}

class AppTheme {
  AppTheme._();

  static const _primaryAccent = Color(0xFFFF6B6B);

  static final dark = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: const Color(0xFF0D0D14),
    colorScheme: const ColorScheme.dark(
      primary: _primaryAccent,
      surface: Color(0xFF16161F),
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFF16161F),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
    ),
    iconTheme: const IconThemeData(color: Colors.white),
    extensions: [
      AppColors(
        background: const Color(0xFF0D0D14),
        surface: const Color(0xFF16161F),
        cardBorder: Colors.white.withOpacity(0.06),
        textPrimary: Colors.white,
        textSecondary: Colors.white.withOpacity(0.7),
        textMuted: Colors.white.withOpacity(0.35),
        accent: _primaryAccent,
        dividerStart: _primaryAccent.withOpacity(0.4),
      ),
    ],
  );
}
