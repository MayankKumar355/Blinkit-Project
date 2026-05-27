import 'dart:async';
import 'package:dowld/features/widgets/showModalBottomNumberSheet.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../cubit/authState/authState.dart';
import '../../cubit/cubitState/cubitState.dart';
import '../../cubit/cubitState/themeCubit.dart';
import '../../repository/userRepository.dart';
import '../contant/bottomNavigationBar.dart';
import 'package:dowld/main.dart';

class BlinkitLoginScreen extends StatefulWidget {
  const BlinkitLoginScreen({super.key});

  @override
  _BlinkitLoginScreenState createState() => _BlinkitLoginScreenState();
}

class _BlinkitLoginScreenState extends State<BlinkitLoginScreen> {
  late ScrollController _scrollController1;
  late ScrollController _scrollController2;
  late ScrollController _scrollController3;
  Timer? _timer;

  String? userName;
  String? userPhone;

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
    _loadUserData();

    _scrollController1 = ScrollController();
    _scrollController2 = ScrollController(initialScrollOffset: 100);
    _scrollController3 = ScrollController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAutoScroll();
    });
  }

  Future<void> _loadUserData() async {
    setState(() {
      userName = prefs.getString('userName') ?? "User";
      userPhone = prefs.getString('userPhone') ?? "XXXXXXXXXX";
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
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController1.dispose();
    _scrollController2.dispose();
    _scrollController3.dispose();
    super.dispose();
  }

  void _navigateToHome(BuildContext context) {
    if (mounted) {
      prefs.setBool('isLoggedIn', true);
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreenExample()),
            (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        final bool dark = themeMode == ThemeMode.dark ||
            (themeMode == ThemeMode.system && MediaQuery.of(context).platformBrightness == Brightness.dark);

        return BlocProvider(
          create: (context) => AuthCubit(userRepository: UserRepository()),
          child: BlocListener<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthSuccess) {
                prefs.setString('userName', state.user.fullName);
                prefs.setString('userPhone', state.user.phoneNumber ?? "");
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Login Successful! Welcome ${state.user.fullName}")),
                );
                _navigateToHome(context);
              } else if (state is AuthError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message), backgroundColor: Colors.red),
                );
              }
            },
            child: Scaffold(
              backgroundColor: dark ? const Color(0xFF0F0F0F) : Colors.white,
              body: Stack(
                children: [
                  // 1. Scrolling Rows
                  SizedBox(
                    height: screenHeight * 0.55,
                    child: SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      child: Column(
                        children: [
                          const SizedBox(height: 50),
                          _buildScrollingRow(_scrollController1, dark),
                          const SizedBox(height: 10),
                          _buildScrollingRow(_scrollController2, dark),
                          const SizedBox(height: 10),
                          _buildScrollingRow(_scrollController3, dark),
                        ],
                      ),
                    ),
                  ),

                  // 2. Gradient Blur Layer
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: 380,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: dark
                              ? [
                            Colors.transparent,
                            const Color(0xFF0F0F0F).withOpacity(0.2),
                            const Color(0xFF0F0F0F).withOpacity(0.8),
                            const Color(0xFF0F0F0F),
                          ]
                              : [
                            Colors.transparent,
                            Colors.white.withOpacity(0.2),
                            Colors.white.withOpacity(0.8),
                            Colors.white,
                          ],
                          stops: const [0.0, 0.4, 0.75, 1.0],
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 40,
                    right: 15,
                    child: SafeArea(
                      child: GestureDetector(
                        onTap: () => _navigateToHome(context),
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

                  Padding(
                    padding: const EdgeInsets.only(top: 290),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 30, 24, 20),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEFE135),
                                borderRadius: BorderRadius.circular(16),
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
                                    children: const [
                                      TextSpan(
                                        text: "it",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          color: Color(0XFF269237),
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
                            const SizedBox(height: 25),

                            // Inner Profile & Zomato Login Card
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: dark ? const Color(0xFF1E1E1E) : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: dark ? Colors.grey.shade800 : Colors.grey.shade200,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: dark ? Colors.black.withOpacity(0.3) : Colors.black.withOpacity(0.05),
                                    blurRadius: 8,
                                  )
                                ],
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    userName ?? "User",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: dark ? Colors.white : Colors.black,
                                    ),
                                  ),
                                  Text(
                                    userPhone ?? "XXXXXXXXXX",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w500,
                                      color: dark ? Colors.grey[400] : Colors.grey.shade600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  BlocBuilder<AuthCubit, AuthState>(
                                    builder: (context, state) {
                                      return ElevatedButton(
                                        onPressed: state is AuthLoading
                                            ? null
                                            : () {
                                          context.read<AuthCubit>().login(
                                            userName ?? "User",
                                            userPhone ?? "",
                                            true,
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xFFD11D2A),
                                          minimumSize: const Size(double.infinity, 54),
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                        ),
                                        child: state is AuthLoading
                                            ? const CircularProgressIndicator(color: Colors.white)
                                            : Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            const Text(
                                              "Login with ",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 16,
                                                color: Colors.white,
                                              ),
                                            ),
                                            Image.asset(
                                              "assets/images/zomatoText.png",
                                              width: 73,
                                              height: 15.44,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                  const Text(
                                    "Access your saved addresses from Zomato automatically!",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontSize: 11, color: Color(0XFF9C9C9C)),
                                  ),
                                  const SizedBox(height: 24),
                                  GestureDetector(
                                    onTap: () => LoginWidgets.showPhoneLoginSheet(context),
                                    child: Text(
                                      "or login with phone number",
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600,
                                        decoration: TextDecoration.underline,
                                        decorationStyle: TextDecorationStyle.dotted,
                                        decorationColor: dark ? Colors.white60 : Colors.grey,
                                        decorationThickness: 3.0,
                                        fontSize: 14,
                                        color: const Color(0XFF269237),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 10),
                            Divider(
                              thickness: 1,
                              color: dark ? Colors.grey.shade800 : Colors.grey.shade200,
                            ),
                            const SizedBox(height: 5),
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  color: dark ? Colors.white60 : Colors.grey.shade500,
                                ),
                                children: [
                                  const TextSpan(text: "By continuing, you agree to our "),
                                  TextSpan(
                                    text: "Terms of service & Privacy policy",
                                    style: GoogleFonts.inter(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: dark ? Colors.white60 : Colors.grey.shade500,
                                      decoration: TextDecoration.underline,
                                      decorationStyle: TextDecorationStyle.dotted,
                                      decorationColor: dark ? Colors.white60 : Colors.grey.shade500,
                                      decorationThickness: 1.5,
                                    ),
                                    recognizer: TapGestureRecognizer()..onTap = () {
                                      print("Terms & Privacy policy tapped");
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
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
        itemExtent: 106,
        itemCount: 1000,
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