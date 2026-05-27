// Logout Function
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/widgets/signUpScreen.dart';

Future<void> _logout(BuildContext context) async {
  bool confirm = await showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Log out?"),
      content: const Text("Kya aap sach mein logout karna chahte hain?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text("Cancel"),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text("Yes, Logout", style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  ) ?? false;

  if (confirm) {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    await prefs.clear();   // Optional: saara data clear

    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const BlinkitSignUpScreen()),
            (route) => false,
      );
    }
  }
}