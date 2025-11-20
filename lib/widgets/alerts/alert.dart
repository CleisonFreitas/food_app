import 'package:flutter/material.dart';
import 'package:food_app/core/constants/app_texts.dart';

enum TipoAlertEnum { error, success, info }

class Alert {
  final String message;
  final TipoAlertEnum tipoAlert;

  Alert._(this.message, this.tipoAlert);

  static void info(BuildContext context, String message) {
    _exibir(context, message, TipoAlertEnum.info);
  }

  static void success(BuildContext context, String message) {
    _exibir(context, message, TipoAlertEnum.success);
  }

  static void error(BuildContext context, String message) {
    _exibir(context, message, TipoAlertEnum.error);
  }

  static void _exibir(
    BuildContext context,
    String message,
    TipoAlertEnum tipo,
  ) {
    final Map<TipoAlertEnum, Color> backgroundColor = {
      TipoAlertEnum.info: const Color.fromARGB(255, 72, 78, 150),
      TipoAlertEnum.success: const Color.fromARGB(255, 106, 138, 125),
      TipoAlertEnum.error: const Color.fromARGB(255, 194, 36, 36),
    };

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: backgroundColor[tipo],
        content: Text(
          message,
          style: AppTexts.regular16.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}