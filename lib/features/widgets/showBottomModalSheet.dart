import 'package:flutter/material.dart';
import '../../helper/blinktLocationSheet.dart';

class ShowBottomSheetButton {
  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => BlinkitLocationSheet()
    );
  }
}