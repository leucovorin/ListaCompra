import 'package:flutter/material.dart';

class AppColors {
  static const Color azul = Color(0xFF2563EB);
  static const Color azulDesactivado = Color(0xFF9DB8F8);
  static const Color azulSuave = Color(0xFFEFF4FF);

  static const Color fondoApp = Color(0xFFF3F4F6);
  static const Color fondoTarjeta = Color(0xFFFFFFFF);

  static const Color textoOscuro = Color(0xFF111827);
  static const Color textoGris = Color(0xFF6B7280);

  static const Color borde = Color(0xFFD1D5DB);
  static const Color divisor = Color(0xFFE5E7EB);

  // Alias en inglés
  static const Color blue = azul;
  static const Color blueDisabled = azulDesactivado;
  static const Color blueSoft = azulSuave;
  static const Color background = fondoApp;
  static const Color textDark = textoOscuro;
  static const Color textMuted = textoGris;
  static const Color border = borde;
  static const Color divider = divisor;
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.azul,
        primary: AppColors.azul,
        surface: AppColors.fondoTarjeta,
      ),
      scaffoldBackgroundColor: AppColors.fondoApp,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.fondoTarjeta,
        foregroundColor: AppColors.textoOscuro,
        elevation: 0,
        centerTitle: false,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(
          color: AppColors.textoOscuro,
        ),
        bodyMedium: TextStyle(
          color: AppColors.textoOscuro,
        ),
        bodySmall: TextStyle(
          color: AppColors.textoGris,
        ),
      ),
    );
  }

  static BoxDecoration get tarjeta => BoxDecoration(
    color: AppColors.fondoTarjeta,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(
      color: AppColors.divisor,
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.04),
        blurRadius: 16,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static ButtonStyle get botonAnadir => FilledButton.styleFrom(
    backgroundColor: AppColors.azul,
    foregroundColor: Colors.white,
    disabledBackgroundColor: AppColors.azulDesactivado,
    disabledForegroundColor: Colors.white,
    minimumSize: const Size(52, 52),
    padding: const EdgeInsets.all(14),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  );
}