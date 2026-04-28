import 'package:flutter/material.dart';

class ProfileColors {
  ProfileColors._();

  static const background = Color(0xFF0A0A12);
  static const surface = Color(0xFF13131E);
  static const heroBg1 = Color(0xFF1C1C2E);
  static const heroBg2 = Color(0xFF16213E);
  static const accent = Color(0xFF4ECCA3);
  static const contactRed = Color(0xFFFF6B6B);
  static const contactGreen = Color(0xFF4ECCA3);
  static const contactOrange = Color(0xFFFFA040);
}

class ProfileTextStyles {
  ProfileTextStyles._();

  static const appBarTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: 0.5,
  );

  static const profileName = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: Colors.white,
    letterSpacing: -0.3,
  );

  static const titleBadge = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: ProfileColors.accent,
    letterSpacing: 0.5,
  );

  static const sectionTitle = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w800,
    letterSpacing: 2,
    color: ProfileColors.accent,
  );

  static const infoLabel = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.3,
  );

  static const infoValue = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static const contactValue = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );

  static const quoteSymbol = TextStyle(fontSize: 40, height: 0.8);

  static const quoteText = TextStyle(
    fontSize: 14,
    height: 1.7,
    fontStyle: FontStyle.italic,
  );
}

class ProfileDecorations {
  ProfileDecorations._();

  static const heroGradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [ProfileColors.heroBg1, ProfileColors.heroBg2],
    ),
  );

  static BoxDecoration avatarBorder = BoxDecoration(
    shape: BoxShape.circle,
    border: Border.all(color: ProfileColors.accent, width: 3),
    boxShadow: [
      BoxShadow(
        color: ProfileColors.accent.withOpacity(0.3),
        blurRadius: 20,
        spreadRadius: 2,
      ),
    ],
  );

  static BoxDecoration titleBadge = BoxDecoration(
    color: ProfileColors.accent.withOpacity(0.12),
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: ProfileColors.accent.withOpacity(0.3)),
  );

  static BoxDecoration cameraButton = BoxDecoration(
    color: ProfileColors.accent,
    shape: BoxShape.circle,
    border: Border.all(color: ProfileColors.heroBg2, width: 2),
  );

  static BoxDecoration card = BoxDecoration(
    color: ProfileColors.surface,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: Colors.white.withOpacity(0.07)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.3),
        blurRadius: 20,
        offset: const Offset(0, 8),
      ),
    ],
  );

  static BoxDecoration sectionTitleBar = BoxDecoration(
    color: ProfileColors.accent,
    borderRadius: BorderRadius.circular(2),
  );

  static BoxDecoration infoIconBox = BoxDecoration(
    color: ProfileColors.accent.withOpacity(0.1),
    borderRadius: BorderRadius.circular(10),
  );

  static BoxDecoration contactIconBox(Color color) => BoxDecoration(
    color: color.withOpacity(0.1),
    borderRadius: BorderRadius.circular(10),
  );

  static BoxDecoration backButton = BoxDecoration(
    color: Colors.white.withOpacity(0.07),
    shape: BoxShape.circle,
    border: Border.all(color: Colors.white.withOpacity(0.12)),
  );

  static BoxDecoration divider = BoxDecoration(
    gradient: LinearGradient(
      colors: [Colors.white.withOpacity(0.07), Colors.transparent],
    ),
  );

  static BoxDecoration dialogShape = BoxDecoration(
    color: ProfileColors.surface,
    borderRadius: BorderRadius.circular(16),
  );
}

class ProfileSpacing {
  ProfileSpacing._();

  static const heroPadding = EdgeInsets.fromLTRB(20, 36, 20, 32);
  static const cardsPadding = EdgeInsets.fromLTRB(20, 0, 20, 20);
  static const cardPadding = EdgeInsets.all(20);
  static const iconPadding = EdgeInsets.all(9);
  static const titleBadgePad = EdgeInsets.symmetric(
    horizontal: 14,
    vertical: 5,
  );
  static const cameraBtnPad = EdgeInsets.all(7);
  static const backBtnMargin = EdgeInsets.all(8);
}
