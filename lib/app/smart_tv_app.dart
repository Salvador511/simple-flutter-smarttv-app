import 'package:flutter/material.dart';

import '../ui/home/tv_home_page.dart';

class SmartTvApp extends StatelessWidget {
  const SmartTvApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(
      brightness: Brightness.dark,
      colorSchemeSeed: const Color(0xFF3D5AFE),
      useMaterial3: true,
    );

    return MaterialApp(
      title: 'Smart TV Demo',
      debugShowCheckedModeBanner: false,
      theme: baseTheme.copyWith(
        scaffoldBackgroundColor: const Color(0xFF050608),
        textTheme: _scaledTextTheme(baseTheme.textTheme, 1.12),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: Colors.white.withValues(alpha: 0.12),
          contentTextStyle: baseTheme.textTheme.bodyMedium?.copyWith(
            color: Colors.white,
          ),
        ),
      ),
      home: const TVHomePage(),
    );
  }
}

TextTheme _scaledTextTheme(TextTheme base, double factor) {
  TextStyle? scale(TextStyle? style) {
    if (style == null || style.fontSize == null) {
      return style;
    }
    return style.copyWith(fontSize: style.fontSize! * factor);
  }

  return base.copyWith(
    displayLarge: scale(base.displayLarge),
    displayMedium: scale(base.displayMedium),
    displaySmall: scale(base.displaySmall),
    headlineLarge: scale(base.headlineLarge),
    headlineMedium: scale(base.headlineMedium),
    headlineSmall: scale(base.headlineSmall),
    titleLarge: scale(base.titleLarge),
    titleMedium: scale(base.titleMedium),
    titleSmall: scale(base.titleSmall),
    bodyLarge: scale(base.bodyLarge),
    bodyMedium: scale(base.bodyMedium),
    bodySmall: scale(base.bodySmall),
    labelLarge: scale(base.labelLarge),
    labelMedium: scale(base.labelMedium),
    labelSmall: scale(base.labelSmall),
  );
}
