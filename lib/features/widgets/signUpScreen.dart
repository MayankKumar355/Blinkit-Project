import 'dart:async';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../contant/bottomNavigationBar.dart';
import '../../cubit/authState/otpState.dart';
import '../../cubit/cubitState/otpCubit.dart';
import '../../cubit/cubitState/themeCubit.dart';
import 'package:dowld/main.dart';
import '../otpScreen.dart';

class BlinkitSignUpScreen extends StatefulWidget {
  const BlinkitSignUpScreen({super.key});

  @override
  _BlinkitSignUpScreenState createState() => _BlinkitSignUpScreenState();
}

class _BlinkitSignUpScreenState extends State<BlinkitSignUpScreen> {
  final TextEditingController phoneController = TextEditingController();

  late ScrollController _scrollController1;
  late ScrollController _scrollController2;
  late ScrollController _scrollController3;
  late ScrollController _scrollController4;
  Timer? _timer;

  final List<String> productImages = [
    'assets/images/banana.png',
    'assets/images/image 2.png',
    'assets/images/image 3.png',
    'assets/images/image 4.png',
    'assets/images/image 5.png',
    'assets/images/image 6.png',
    'assets/images/image 7.png',
    'assets/images/image 8.png',
  ];

  @override
  void initState() {
    super.initState();
    _scrollController1 = ScrollController();
    _scrollController2 = ScrollController(initialScrollOffset: 100);
    _scrollController3 = ScrollController();
    _scrollController4 = ScrollController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAutoScroll();
    });
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(milliseconds: 45), (timer) {
      if (!mounted) return;
      void scroll(ScrollController controller, double speed) {
        if (controller.hasClients && controller.position.hasContentDimensions) {
          double maxScroll = controller.position.maxScrollExtent;
          double currentOffset = controller.offset;
          if (currentOffset >= maxScroll) {
            controller.jumpTo(0);
          } else {
            controller.jumpTo(currentOffset + speed);
          }
        }
      }
      scroll(_scrollController1, 1.0);
      scroll(_scrollController2, 1.0);
      scroll(_scrollController3, 1.0);
      scroll(_scrollController4, 1.0);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController1.dispose();
    _scrollController2.dispose();
    _scrollController3.dispose();
    _scrollController4.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final bool isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        final bool dark = themeMode == ThemeMode.dark ||
            (themeMode == ThemeMode.system && MediaQuery.of(context).platformBrightness == Brightness.dark);

        // 🚀 BlocListener lagaya taaki state change hote hi action le sakein
        return BlocListener<OtpCubit, OtpState>(
          listener: (context, state) {
            if (state is OtpCodeSent) {
              // OTP Send hote hi next screen par jao
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OTPScreen(phoneNumber: phoneController.text),
                ),
              );
            } else if (state is OtpError) {
              // Error aane par Snackbaar dikhao
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            }
          },
          child: Scaffold(
            backgroundColor: dark ? const Color(0xFF0F0F0F) : Colors.white,
            resizeToAvoidBottomInset: true,
            body: Stack(
              children: [
                // 1. Background Scrolling Rows
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: isKeyboardOpen ? screenHeight * 0.25 : screenHeight * 0.55,
                  child: SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        const SizedBox(height: 50),
                        _buildScrollingRow(_scrollController1, dark),
                        const SizedBox(height: 10),
                        _buildScrollingRow(_scrollController2, dark),
                        if (!isKeyboardOpen) ...[
                          const SizedBox(height: 10),
                          _buildScrollingRow(_scrollController3, dark),
                          const SizedBox(height: 10),
                          _buildScrollingRow(_scrollController4, dark),
                        ]
                      ],
                    ),
                  ),
                ),

                // 2. Background Gradient Fade
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 200),
                  top: 0,
                  left: 0,
                  right: 0,
                  height: isKeyboardOpen ? screenHeight * 0.26 : screenHeight * 0.56,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: dark
                            ? [Colors.transparent, Colors.black.withOpacity(0.8)]
                            : [Colors.transparent, Colors.white.withOpacity(0.95)],
                        stops: const [0.20, 0.95],
                      ),
                    ),
                  ),
                ),

                // 3. Skip Login Button
                Positioned(
                  top: 45,
                  right: 15,
                  child: SafeArea(
                    child: GestureDetector(
                      onTap: () {
                        prefs.setBool('isLoggedIn', true);
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const HomeScreenExample()),
                              (route) => false,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: dark ? Colors.white.withOpacity(0.15) : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: dark ? Colors.white.withOpacity(0.2) : Colors.grey.shade300,
                          ),
                        ),
                        child: Text(
                          "Skip login",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: dark ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // 4. Main Login Form Section
                Align(
                  alignment: Alignment.bottomCenter,
                  child: SafeArea(
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 10),
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                  color: const Color(0xFFFCDB14),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: dark ? [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.5),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    )
                                  ] : []
                              ),
                              child: Center(
                                child: RichText(
                                  text: TextSpan(
                                    text: "blink",
                                    style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      letterSpacing: -0.5,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: "it",
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 18,
                                          color: const Color(0XFF269237),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 15),
                            Text(
                              "India’s last minute app",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w800,
                                fontSize: 22,
                                color: dark ? Colors.white : Colors.black,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              "Log In or Sign Up",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 15,
                                color: dark ? Colors.white70 : Colors.grey.shade500,
                              ),
                            ),
                            const SizedBox(height: 25),
                            Container(
                              decoration: BoxDecoration(
                                color: dark ? const Color(0xFF1E1E1E) : Colors.white,
                                border: Border.all(
                                  color: dark ? Colors.grey.shade800 : Colors.grey.shade200,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: Text("+91", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: dark ? Colors.white : Colors.black)),
                                  ),
                                  Expanded(
                                    child: TextField(
                                      controller: phoneController,
                                      keyboardType: TextInputType.phone,
                                      style: TextStyle(color: dark ? Colors.white : Colors.black),
                                      decoration: InputDecoration(
                                        hintText: "Enter mobile number",
                                        hintStyle: TextStyle(
                                          color: dark ? Colors.grey.shade500 : Colors.grey.shade400,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),

                            // 🚀 BlocBuilder lagaya Continue button par loader handle karne ke liye
                            BlocBuilder<OtpCubit, OtpState>(
                              builder: (context, state) {
                                final isLoading = state is OtpLoading;

                                return ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blueGrey.shade300,
                                    minimumSize: const Size(double.infinity, 54),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    elevation: 0,
                                  ),
                                  onPressed: isLoading
                                      ? null
                                      : () {
                                    if (phoneController.text.isNotEmpty) {
                                      // Cubit function trigger kiya
                                      context.read<OtpCubit>().sendOTP(phoneController.text);
                                    }
                                  },
                                  child: isLoading
                                      ? const CircularProgressIndicator(color: Colors.white)
                                      : const Text(
                                    "Continue",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 10),
                            Divider(
                              thickness: 1,
                              color: dark ? Colors.grey.shade800 : Colors.grey.shade200,
                            ),
                            const SizedBox(height: 10),
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: GoogleFonts.inter(
                                  fontSize: 8,
                                  fontWeight: FontWeight.w400,
                                  color: dark ? Colors.white60 : Colors.grey,
                                ),
                                children: [
                                  const TextSpan(text: "By continuing, you agree to our "),
                                  TextSpan(
                                    text: "Terms of service & Privacy policy",
                                    style: GoogleFonts.inter(
                                      fontSize: 8,
                                      fontWeight: FontWeight.w400,
                                      color: dark ? Colors.white60 : Colors.grey,
                                      decoration: TextDecoration.underline,
                                      decorationStyle: TextDecorationStyle.dotted,
                                      decorationColor: dark ? Colors.white60 : Colors.grey,
                                      decorationThickness: 2.0,
                                    ),
                                    recognizer: TapGestureRecognizer()..onTap = () {},
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildScrollingRow(ScrollController controller, bool dark) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        controller: controller,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 100,
        itemExtent: 106,
        itemBuilder: (context, index) {
          return Container(
            width: 90,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: dark ? const Color(0xFF1E1E1E) : Colors.blue.shade50,
              borderRadius: BorderRadius.circular(18),
            ),
            padding: const EdgeInsets.all(12),
            child: Image.asset(
              productImages[index % productImages.length],
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.fastfood, color: Colors.grey),
            ),
          );
        },
      ),
    );
  }
}