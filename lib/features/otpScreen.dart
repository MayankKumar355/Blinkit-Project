import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dowld/cubit/cubitState/themeCubit.dart';
import 'package:dowld/main.dart';
import '../../contant/bottomNavigationBar.dart';

import '../cubit/authState/otpState.dart';
import '../cubit/cubitState/otpCubit.dart';

class OTPScreen extends StatefulWidget {
  final String phoneNumber;

  const OTPScreen({
    super.key,
    required this.phoneNumber,
  });

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final TextEditingController c1 = TextEditingController();
  final TextEditingController c2 = TextEditingController();
  final TextEditingController c3 = TextEditingController();
  final TextEditingController c4 = TextEditingController();
  final TextEditingController c5 = TextEditingController();
  final TextEditingController c6 = TextEditingController();

  @override
  void dispose() {
    c1.dispose();
    c2.dispose();
    c3.dispose();
    c4.dispose();
    c5.dispose();
    c6.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        final bool dark = themeMode == ThemeMode.dark ||
            (themeMode == ThemeMode.system && MediaQuery.of(context).platformBrightness == Brightness.dark);

        return BlocConsumer<OtpCubit, OtpState>(
          listener: (context, state) {
            if (state is OtpAuthenticated) {
              prefs.setBool('isLoggedIn', true);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreenExample()),
                    (route) => false,
              );
            } else if (state is OtpError) {
              // Galat OTP dene par error popup dikhao
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            }
          },
          builder: (context, state) {
            final bool isLoading = state is OtpLoading;

            return Scaffold(
              backgroundColor: dark ? const Color(0xFF0F0F0F) : Colors.white,
              appBar: AppBar(
                leading: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: CircleAvatar(
                    backgroundColor: dark ? const Color(0xFF1E1E1E) : Colors.white,
                    child: Icon(Icons.arrow_back, color: dark ? Colors.white : Colors.black),
                  ),
                ),
                title: Text(
                  "OTP verification",
                  style: TextStyle(
                    color: dark ? Colors.white : Colors.black87,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: dark ? const Color(0xFF0F0F0F) : Colors.white,
                elevation: 0,
              ),
              body: Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: screenHeight * 0.05),
                      Text(
                        "We've sent a verification code to",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, color: dark ? Colors.white70 : Colors.black),
                      ),
                      Text(
                        "+91 ${widget.phoneNumber}",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: dark ? Colors.white : Colors.black,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.05),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _otpInputBox(context, c1, true, false, dark),
                          _otpInputBox(context, c2, false, false, dark),
                          _otpInputBox(context, c3, false, false, dark),
                          _otpInputBox(context, c4, false, false, dark),
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.04),
                      Text(
                        "Resend OTP in --",
                        style: TextStyle(color: dark ? Colors.grey.shade500 : Colors.grey.shade700, fontSize: 15),
                      ),
                      SizedBox(height: screenHeight * 0.3),
                      SizedBox(
                        width: 200,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                            String fullOtp = c1.text + c2.text + c3.text + c4.text;
                            if (fullOtp.length == 4) {
                              context.read<OtpCubit>().verifyOTP(widget.phoneNumber, fullOtp);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Kripya poora 6 digit ka OTP dalein")),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isLoading
                                ? (dark ? Colors.grey.shade800 : Colors.grey.shade200)
                                : Colors.green,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(color: Colors.white)
                              : Text(
                            "Verify & Login",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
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
      },
    );
  }

  Widget _otpInputBox(BuildContext context, TextEditingController controller, bool first, bool last, bool dark) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.13,
      height: MediaQuery.of(context).size.width * 0.15,
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1E1E1E) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: dark ? Border.all(color: Colors.grey.shade800) : null,
      ),
      child: TextField(
        controller: controller,
        autofocus: first,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: dark ? Colors.white : Colors.black),
        decoration: const InputDecoration(
          counterText: "",
          border: InputBorder.none,
        ),
        onChanged: (value) {
          if (value.length == 1 && !last) {
            FocusScope.of(context).nextFocus();
          }
          if (value.isEmpty && !first) {
            FocusScope.of(context).previousFocus();
          }
        },
      ),
    );
  }
}