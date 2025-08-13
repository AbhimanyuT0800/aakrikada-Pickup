import 'package:aakrikada_pickup/main.dart';
import 'package:flutter/material.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showAppSnakBar(
  String message,
  Color color,
) {
  return MainApp.scaffoldMessagerKey.currentState!.showSnackBar(
    SnackBar(content: Text(message), backgroundColor: color),
  );
}
