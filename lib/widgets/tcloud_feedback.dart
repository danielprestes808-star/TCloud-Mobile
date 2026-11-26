import 'package:flutter/material.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? showTCloudSnack(
  BuildContext context,
  String message, {
  SnackBarAction? action,
}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return null;

  messenger.clearSnackBars();
  return messenger.showSnackBar(
    SnackBar(
      content: Text(message),
      action: action,
      duration: const Duration(seconds: 2),
      behavior: SnackBarBehavior.floating,
    ),
  );
}

ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? showTCloudSnackBar(
  BuildContext context,
  SnackBar snackBar,
) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return null;

  messenger.clearSnackBars();
  return messenger.showSnackBar(
    SnackBar(
      content: snackBar.content,
      action: snackBar.action,
      duration: const Duration(seconds: 2),
      behavior: SnackBarBehavior.floating,
      backgroundColor: snackBar.backgroundColor,
    ),
  );
}
