import 'package:flutter/material.dart';

class AppUtils {
  const AppUtils._();
  static void scrollTo(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(microseconds: 400),
      curve: Curves.easeInOut,
    );
  }
}
