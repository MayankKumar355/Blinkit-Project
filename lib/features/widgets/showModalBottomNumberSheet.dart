import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../cubit/authState/otpState.dart';
import '../../cubit/cubitState/otpCubit.dart';
import '../../cubit/cubitState/themeCubit.dart';
import '../otpScreen.dart';
class LoginWidgets {
  static final TextEditingController phoneController = TextEditingController();

  static void showPhoneLoginSheet(BuildContext context) {
    final themeCubit = context.read<ThemeCubit>();
    final otpCubit = context.read<OtpCubit>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (modalContext) {
        return MultiBlocProvider(
          providers: [
            BlocProvider.value(value: themeCubit),
            BlocProvider.value(value: otpCubit),
          ],
          child: BlocListener<OtpCubit, OtpState>(
            listener: (context, state) {
              if (state is OtpCodeSent) {
                Navigator.pop(modalContext); // Pehle bottom sheet close hogi
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OTPScreen(phoneNumber: phoneController.text),
                  ),
                );
              } else if (state is OtpError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message), backgroundColor: Colors.red),
                );
              }
            },
            child: BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, themeMode) {
                final bool dark = themeMode == ThemeMode.dark ||
                    (themeMode == ThemeMode.system && MediaQuery.of(context).platformBrightness == Brightness.dark);

                return StatefulBuilder(
                  builder: (BuildContext context, StateSetter setModalState) {
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: MediaQuery.of(modalContext).viewInsets.bottom,
                          ),
                          child: Container(
                            height: 350,
                            decoration: BoxDecoration(
                              color: dark ? const Color(0xFF0F0F0F) : Colors.white,
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Log In or Sign Up",
                                    style: GoogleFonts.poppins(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: dark ? Colors.white : Colors.black,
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
                                          child: Text(
                                            "+91",
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: dark ? Colors.white : Colors.black,
                                            ),
                                          ),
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
                                  const SizedBox(height: 20),

                                  // 🚀 Button par Cubit State ke mutabik Loader handle kiya
                                  BlocBuilder<OtpCubit, OtpState>(
                                    builder: (context, state) {
                                      final bool isLoading = state is OtpLoading;

                                      return ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0XFF269237),
                                          minimumSize: const Size(double.infinity, 54),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                          elevation: 0,
                                        ),
                                        onPressed: isLoading
                                            ? null
                                            : () {
                                          if (phoneController.text.isNotEmpty) {
                                            // 🚀 Firebase ki jagah Cubit call kiya
                                            context.read<OtpCubit>().sendOTP(phoneController.text);
                                          }
                                        },
                                        child: isLoading
                                            ? const CircularProgressIndicator(color: Colors.white)
                                            : const Text(
                                          "Continue",
                                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 20),
                                  RichText(
                                    textAlign: TextAlign.center,
                                    text: TextSpan(
                                      style: GoogleFonts.poppins(
                                        fontSize: 10,
                                        color: dark ? Colors.white60 : Colors.grey,
                                      ),
                                      children: const [
                                        TextSpan(text: "By continuing, you agree to our "),
                                        TextSpan(text: "Terms of service", style: TextStyle(decoration: TextDecoration.underline)),
                                        TextSpan(text: " & "),
                                        TextSpan(text: "Privacy policy", style: TextStyle(decoration: TextDecoration.underline)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: -60,
                          right: 24,
                          child: GestureDetector(
                            onTap: () => Navigator.pop(modalContext),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: dark ? Colors.white : Colors.black,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.close,
                                color: dark ? Colors.black : Colors.white,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}