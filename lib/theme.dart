import 'package:material_ui/material_ui.dart';

/// The three surfaces from the Habit Grid design tokens.
abstract final class AppColors {
  // Light
  static const lightBackground = Color(
    0xFFF5F6F2,
  );
  static const lightCard = Color(
    0xFFFFFFFF,
  );
  static const lightText = Color(
    0xFF14261F,
  );
  static const lightMutedText = Color(
    0xFF566A60,
  );
  static const lightMain = Color(
    0xFF123D2F,
  );
  static const lightSelectedChip =
      Color(0xFFE3F1C6);

  // Dark
  static const darkBackground = Color(
    0xFF0F1A15,
  );
  static const darkCard = Color(
    0xFF17261F,
  );
  static const darkText = Color(
    0xFFEAF3EC,
  );
  static const darkMutedText = Color(
    0xFFA5B8AD,
  );
  static const darkMain = Color(
    0xFF7FC77A,
  );
  static const darkSelectedChip = Color(
    0xFF2B4A2F,
  );

  // Black (level 15)
  static const blackBackground = Color(
    0xFF000000,
  );
  static const blackCard = Color(
    0xFF0B0B0B,
  );
  static const blackText = Color(
    0xFFEAF3EC,
  );
  static const blackMutedText = Color(
    0xFFA5B8AD,
  );
  static const blackMain = Color(
    0xFF7FC77A,
  );
  static const blackSelectedChip =
      Color(0xFF1E3A22);

  // Six habit/list colors. Use their text variants for small colored labels.
  static const deepGreen = Color(
    0xFF1F6B49,
  );
  static const green = Color(
    0xFF2F8B63,
  );
  static const blue = Color(0xFF3F93C4);
  static const rose = Color(0xFFDD6E9E);
  static const gold = Color(0xFFF7ECC8);
  static const violet = Color(
    0xFF7C5CC4,
  );

  static const greenText = Color(
    0xFF1F6B49,
  );
  static const blueText = Color(
    0xFF27719E,
  );
  static const roseText = Color(
    0xFFB24A7A,
  );
  static const redText = Color(
    0xFFB83248,
  );

  static const darkGreen = Color(
    0xFF123D2F,
  );
  static const darkGreenHabit = Color(
    0xFF1E3A22,
  );
  static const darkBlue = Color(
    0xFF6DB6E0,
  );
  static const darkRose = Color(
    0xFFEA8FB5,
  );
  static const darkViolet = Color(
    0xFFB7A0F0,
  );
  static const darkGold = Color(
    0xFF3A2F10,
  );
  static const darkGreenCategory =
      Color(0xFF5CBF8A);

  static const blackGreenHabit = Color(
    0xFF1E3A22,
  );
  static const blackBlue = Color(
    0xFF6DB6E0,
  );
  static const blackRose = Color(
    0xFFEA8FB5,
  );
  static const blackViolet = Color(
    0xFFB7A0F0,
  );
  static const blackGold = Color(
    0xFF2A2210,
  );

  static const manaText = Color(
    0xFF5C4A24,
  );
  static const strikeRed = Color(
    0xFFD9475C,
  );
  static const darkStrikeRed = Color(
    0xFFEF7385,
  );
}

/// App-wide themes matching the light, dark, and level 15 black designs.
abstract final class AppTheme {
  static final ThemeData light =
      _buildTheme(
        brightness: Brightness.light,
        background:
            AppColors.lightBackground,
        card: AppColors.lightCard,
        text: AppColors.lightText,
        mutedText:
            AppColors.lightMutedText,
        main: AppColors.lightMain,
      );

  static final ThemeData dark =
      _buildTheme(
        brightness: Brightness.dark,
        background:
            AppColors.darkBackground,
        card: AppColors.darkCard,
        text: AppColors.darkText,
        mutedText:
            AppColors.darkMutedText,
        main: AppColors.darkMain,
      );

  static final ThemeData black =
      _buildTheme(
        brightness: Brightness.dark,
        background:
            AppColors.blackBackground,
        card: AppColors.blackCard,
        text: AppColors.blackText,
        mutedText:
            AppColors.blackMutedText,
        main: AppColors.blackMain,
      );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required Color background,
    required Color card,
    required Color text,
    required Color mutedText,
    required Color main,
  }) {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: main,
          brightness: brightness,
          surface: card,
        ).copyWith(
          primary: main,
          onPrimary:
              brightness ==
                  Brightness.light
              ? Colors.white
              : AppColors
                    .darkBackground,
          surface: card,
          onSurface: text,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor:
          background,
      cardColor: card,
      textTheme:
          (brightness ==
                      Brightness.light
                  ? ThemeData.light()
                        .textTheme
                  : ThemeData.dark()
                        .textTheme)
              .apply(
                bodyColor: text,
                displayColor: text,
              ),
      hintColor: mutedText,
    );
  }
}
