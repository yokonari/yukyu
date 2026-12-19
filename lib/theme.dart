import "package:flutter/material.dart";

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      // 操作要素は濃いグレーに寄せ、白い画面上で十分なコントラストを保つ。
      primary: Color(0xff303030),
      surfaceTint: Color(0xff303030),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xffe4e4e4),
      onPrimaryContainer: Color(0xff202020),
      secondary: Color(0xff5f6368),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xffeeeeee),
      onSecondaryContainer: Color(0xff303030),
      tertiary: Color(0xff707070),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xffe8e8e8),
      onTertiaryContainer: Color(0xff282828),
      error: Color(0xffba1a1a),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffffdad6),
      onErrorContainer: Color(0xff93000a),
      surface: Color(0xffffffff),
      onSurface: Color(0xff202020),
      onSurfaceVariant: Color(0xff666666),
      outline: Color(0xff8a8a8a),
      outlineVariant: Color(0xffd6d6d6),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff303030),
      inversePrimary: Color(0xffd0d0d0),
      primaryFixed: Color(0xffe4e4e4),
      onPrimaryFixed: Color(0xff181818),
      primaryFixedDim: Color(0xffc8c8c8),
      onPrimaryFixedVariant: Color(0xff404040),
      secondaryFixed: Color(0xffeeeeee),
      onSecondaryFixed: Color(0xff202020),
      secondaryFixedDim: Color(0xffd2d2d2),
      onSecondaryFixedVariant: Color(0xff484848),
      tertiaryFixed: Color(0xffe8e8e8),
      onTertiaryFixed: Color(0xff202020),
      tertiaryFixedDim: Color(0xffcccccc),
      onTertiaryFixedVariant: Color(0xff484848),
      surfaceDim: Color(0xffdedede),
      surfaceBright: Color(0xffffffff),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfffafafa),
      surfaceContainer: Color(0xfff5f5f5),
      surfaceContainerHigh: Color(0xffeeeeee),
      surfaceContainerHighest: Color(0xffe5e5e5),
    );
  }

  ThemeData light() {
    return theme(lightScheme());
  }

  static ColorScheme lightMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff3c370f),
      surfaceTint: Color(0xff665f34),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff756e41),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff3a3624),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff726d58),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff273b20),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff5d7354),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff740006),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffcf2c27),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfffef9f2),
      onSurface: Color(0xff12110e),
      onSurfaceVariant: Color(0xff38362c),
      outline: Color(0xff555247),
      outlineVariant: Color(0xff706d60),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff32302c),
      inversePrimary: Color(0xffd1c793),
      primaryFixed: Color(0xff756e41),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff5c552b),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff726d58),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff595541),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff5d7354),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff455b3d),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffcac6c0),
      surfaceBright: Color(0xfffef9f2),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfff8f3ec),
      surfaceContainer: Color(0xffece7e1),
      surfaceContainerHigh: Color(0xffe1dcd6),
      surfaceContainerHighest: Color(0xffd5d1cb),
    );
  }

  ThemeData lightMediumContrast() {
    return theme(lightMediumContrastScheme());
  }

  static ColorScheme lightHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff312d06),
      surfaceTint: Color(0xff665f34),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff504a21),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff2f2c1b),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff4d4936),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff1d3117),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff394f32),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff600004),
      onError: Color(0xffffffff),
      errorContainer: Color(0xff98000a),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfffef9f2),
      onSurface: Color(0xff000000),
      onSurfaceVariant: Color(0xff000000),
      outline: Color(0xff2e2c22),
      outlineVariant: Color(0xff4c493e),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff32302c),
      inversePrimary: Color(0xffd1c793),
      primaryFixed: Color(0xff504a21),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff38330c),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff4d4936),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff363321),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff394f32),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff23381d),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffbcb8b2),
      surfaceBright: Color(0xfffef9f2),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfff5f0ea),
      surfaceContainer: Color(0xffe6e2dc),
      surfaceContainerHigh: Color(0xffd8d4ce),
      surfaceContainerHighest: Color(0xffcac6c0),
    );
  }

  ThemeData lightHighContrast() {
    return theme(lightHighContrastScheme());
  }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      // ライトテーマと同じく無彩色で統一し、暗い面とのコントラストを確保する。
      primary: Color(0xfff2f2f2),
      surfaceTint: Color(0xfff2f2f2),
      onPrimary: Color(0xff202020),
      primaryContainer: Color(0xff424242),
      onPrimaryContainer: Color(0xfff5f5f5),
      secondary: Color(0xffc7c7c7),
      onSecondary: Color(0xff282828),
      secondaryContainer: Color(0xff3a3a3a),
      onSecondaryContainer: Color(0xffeeeeee),
      tertiary: Color(0xffb8b8b8),
      onTertiary: Color(0xff242424),
      tertiaryContainer: Color(0xff404040),
      onTertiaryContainer: Color(0xffeeeeee),
      error: Color(0xffffb4ab),
      onError: Color(0xff690005),
      errorContainer: Color(0xff93000a),
      onErrorContainer: Color(0xffffdad6),
      surface: Color(0xff0f0f0f),
      onSurface: Color(0xffeeeeee),
      onSurfaceVariant: Color(0xffb8b8b8),
      outline: Color(0xff777777),
      outlineVariant: Color(0xff444444),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffeeeeee),
      inversePrimary: Color(0xff505050),
      primaryFixed: Color(0xffe4e4e4),
      onPrimaryFixed: Color(0xff181818),
      primaryFixedDim: Color(0xffc8c8c8),
      onPrimaryFixedVariant: Color(0xff404040),
      secondaryFixed: Color(0xffeeeeee),
      onSecondaryFixed: Color(0xff202020),
      secondaryFixedDim: Color(0xffd2d2d2),
      onSecondaryFixedVariant: Color(0xff484848),
      tertiaryFixed: Color(0xffe8e8e8),
      onTertiaryFixed: Color(0xff202020),
      tertiaryFixedDim: Color(0xffcccccc),
      onTertiaryFixedVariant: Color(0xff484848),
      surfaceDim: Color(0xff0b0b0b),
      surfaceBright: Color(0xff343434),
      surfaceContainerLowest: Color(0xff0c0c0c),
      surfaceContainerLow: Color(0xff121212),
      surfaceContainer: Color(0xff161616),
      surfaceContainerHigh: Color(0xff242424),
      surfaceContainerHighest: Color(0xff343434),
    );
  }

  ThemeData dark() {
    return theme(darkScheme());
  }

  static ColorScheme darkMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffe7dda7),
      surfaceTint: Color(0xffd1c793),
      onPrimary: Color(0xff2b2602),
      primaryContainer: Color(0xffcac18d),
      onPrimaryContainer: Color(0xff37320b),
      secondary: Color(0xffe3dcc3),
      onSecondary: Color(0xff292615),
      secondaryContainer: Color(0xff96917a),
      onSecondaryContainer: Color(0xff000000),
      tertiary: Color(0xffcae4bd),
      onTertiary: Color(0xff172a11),
      tertiaryContainer: Color(0xffaec7a2),
      onTertiaryContainer: Color(0xff22361c),
      error: Color(0xffffd2cc),
      onError: Color(0xff540003),
      errorContainer: Color(0xffff5449),
      onErrorContainer: Color(0xff000000),
      surface: Color(0xff141310),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffe1dccd),
      outline: Color(0xffb6b2a3),
      outlineVariant: Color(0xff949083),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe6e2dc),
      inversePrimary: Color(0xff4e4920),
      primaryFixed: Color(0xffede4ad),
      onPrimaryFixed: Color(0xff141100),
      primaryFixedDim: Color(0xffd1c793),
      onPrimaryFixedVariant: Color(0xff3c370f),
      secondaryFixed: Color(0xffe9e3c8),
      onSecondaryFixed: Color(0xff141104),
      secondaryFixedDim: Color(0xffcdc7ae),
      onSecondaryFixedVariant: Color(0xff3a3624),
      tertiaryFixed: Color(0xffd0eac3),
      onTertiaryFixed: Color(0xff031502),
      tertiaryFixedDim: Color(0xffb5cea8),
      onTertiaryFixedVariant: Color(0xff273b20),
      surfaceDim: Color(0xff141310),
      surfaceBright: Color(0xff464440),
      surfaceContainerLowest: Color(0xff080705),
      surfaceContainerLow: Color(0xff1f1e1a),
      surfaceContainer: Color(0xff292824),
      surfaceContainerHigh: Color(0xff34322e),
      surfaceContainerHighest: Color(0xff3f3d39),
    );
  }

  ThemeData darkMediumContrast() {
    return theme(darkMediumContrastScheme());
  }

  static ColorScheme darkHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xfffbf1b9),
      surfaceTint: Color(0xffd1c793),
      onPrimary: Color(0xff000000),
      primaryContainer: Color(0xffcdc48f),
      onPrimaryContainer: Color(0xff0e0b00),
      secondary: Color(0xfff7f0d5),
      onSecondary: Color(0xff000000),
      secondaryContainer: Color(0xffc9c3aa),
      onSecondaryContainer: Color(0xff0d0b01),
      tertiary: Color(0xffdef8d0),
      onTertiary: Color(0xff000000),
      tertiaryContainer: Color(0xffb1caa5),
      onTertiaryContainer: Color(0xff000f00),
      error: Color(0xffffece9),
      onError: Color(0xff000000),
      errorContainer: Color(0xffffaea4),
      onErrorContainer: Color(0xff220001),
      surface: Color(0xff141310),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffffffff),
      outline: Color(0xfff5f0e0),
      outlineVariant: Color(0xffc7c2b4),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe6e2dc),
      inversePrimary: Color(0xff4e4920),
      primaryFixed: Color(0xffede4ad),
      onPrimaryFixed: Color(0xff000000),
      primaryFixedDim: Color(0xffd1c793),
      onPrimaryFixedVariant: Color(0xff141100),
      secondaryFixed: Color(0xffe9e3c8),
      onSecondaryFixed: Color(0xff000000),
      secondaryFixedDim: Color(0xffcdc7ae),
      onSecondaryFixedVariant: Color(0xff141104),
      tertiaryFixed: Color(0xffd0eac3),
      onTertiaryFixed: Color(0xff000000),
      tertiaryFixedDim: Color(0xffb5cea8),
      onTertiaryFixedVariant: Color(0xff031502),
      surfaceDim: Color(0xff141310),
      surfaceBright: Color(0xff52504b),
      surfaceContainerLowest: Color(0xff000000),
      surfaceContainerLow: Color(0xff21201c),
      surfaceContainer: Color(0xff32302c),
      surfaceContainerHigh: Color(0xff3d3b37),
      surfaceContainerHighest: Color(0xff484742),
    );
  }

  ThemeData darkHighContrast() {
    return theme(darkHighContrastScheme());
  }

  ThemeData theme(ColorScheme colorScheme) => ThemeData(
    useMaterial3: true,
    brightness: colorScheme.brightness,
    colorScheme: colorScheme,
    // アプリ全体の既定フォントをLINE Seed JPにする。
    fontFamily: 'LINESeedJP',
    textTheme: textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    ),
    // 選択中と未選択の背景に明度差を付ける。
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? colorScheme.primaryContainer
              : colorScheme.surfaceContainer;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? colorScheme.onPrimaryContainer
              : colorScheme.onSurfaceVariant;
        }),
        side: WidgetStatePropertyAll(BorderSide(color: colorScheme.outline)),
      ),
    ),
    scaffoldBackgroundColor: colorScheme.surface,
    canvasColor: colorScheme.surface,
  );

  List<ExtendedColor> get extendedColors => [];
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
