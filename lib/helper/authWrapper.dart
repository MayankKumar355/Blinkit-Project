import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../contant/bottomNavigationBar.dart';
import '../features/widgets/signUpScreen.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool? isLoggedIn;

  @override
  void initState() {
    super.initState();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (mounted) {
        setState(() {
          isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoggedIn = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoggedIn == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            color: Color(0XFF269237),
          ),
        ),
      );
    }

    return isLoggedIn! ? const HomeScreenExample() : const BlinkitSignUpScreen();
  }
}