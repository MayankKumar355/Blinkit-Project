import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';
import '../../cubit/authState/aiAgentState.dart';
import '../../cubit/cubitState/aiAgentCubit.dart';
import '../../cubit/cubitState/searchCubit.dart';
class BlinkitMicOverlay extends StatefulWidget {
  const BlinkitMicOverlay({super.key});

  static void show(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (context) => const BlinkitMicOverlay(),
    );
  }

  @override
  State<BlinkitMicOverlay> createState() => _BlinkitMicOverlayState();
}

class _BlinkitMicOverlayState extends State<BlinkitMicOverlay> with SingleTickerProviderStateMixin {
  String recognizedText = "Listening for your order...";
  late AnimationController _rippleController;

  @override
  void initState() {
    super.initState();
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _rippleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return BlocListener<AiAgentCubit, AiAgentState>(
      listener: (context, state) {
        if (state is AiAgentLoading) {
          setState(() {
            recognizedText = "Blinkit AI is thinking...";
          });
        }
        if (state is AiAgentSuccess) {
          Navigator.pop(context);
          if (state.responseData.action == "SEARCH_AND_ADD") {
            String keyword = state.responseData.keyword;
            context.read<SearchCubit>().performSearch(keyword);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.responseData.aiResponse),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.responseData.aiResponse),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        }
        if (state is AiAgentFailure) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Error: ${state.error}"),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
          child: Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.85,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              decoration: BoxDecoration(
                color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Blinkit Smart Voice",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 35),
                  GestureDetector(
                    onTap: () {
                      String sampleVoiceInput = "Bhai do packet maggie chahiye";
                      context.read<AiAgentCubit>().processVoiceInput(sampleVoiceInput);
                    },
                    child: AnimatedBuilder(
                      animation: _rippleController,
                      builder: (context, child) {
                        return Container(
                          padding: EdgeInsets.all(12 * _rippleController.value),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFFED3237).withOpacity(0.15 * (1 - _rippleController.value)),
                          ),
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFED3237),
                            ),
                            child: const Icon(Icons.mic, size: 36, color: Colors.white),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 35),
                  Text(
                    recognizedText,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white70 : Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Tap mic to simulate voice input",
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}