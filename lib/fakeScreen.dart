// // import 'package:dowld/features/otpScreen.dart';
// // import 'package:flutter/material.dart';
// // import 'package:google_fonts/google_fonts.dart';
// //
// // class LoginWidgets {
// //   static void showPhoneLoginSheet(BuildContext context) {
// //     showModalBottomSheet(
// //       context: context,
// //       isScrollControlled: true,
// //       backgroundColor: Colors.transparent, // Background transparent hona zaroori hai
// //       builder: (context) {
// //         return Stack(
// //           alignment: Alignment.topCenter,
// //           clipBehavior: Clip.none, // Taaki icon sheet ke bahar dikh sake
// //           children: [
// //             // 1. Main Bottom Sheet Container
// //             Container(
// //               padding: EdgeInsets.only(
// //                 bottom: MediaQuery.of(context).viewInsets.bottom,
// //               ),
// //               decoration: const BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
// //               ),
// //               child: Padding(
// //                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
// //                 child: Column(
// //                   mainAxisSize: MainAxisSize.min,
// //                   children: [
// //                     Text(
// //                       "Log In or Sign Up",
// //                       style: GoogleFonts.poppins(
// //                         fontSize: 20,
// //                         fontWeight: FontWeight.bold,
// //                         color: Colors.black,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 25),
// //                     // Mobile Number Input Field
// //                     Container(
// //                       decoration: BoxDecoration(
// //                         border: Border.all(color: Colors.grey.shade300),
// //                         borderRadius: BorderRadius.circular(12),
// //                       ),
// //                       child: Row(
// //                         children: [
// //                           const Padding(
// //                             padding: EdgeInsets.symmetric(horizontal: 16),
// //                             child: Text(
// //                               "+91",
// //                               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //                             ),
// //                           ),
// //                           Expanded(
// //                             child: TextField(
// //                               keyboardType: TextInputType.phone,
// //                               autofocus: true,
// //                               style: const TextStyle(fontSize: 16),
// //                               decoration: InputDecoration(
// //                                 hintText: "Enter mobile number",
// //                                 hintStyle: TextStyle(color: Colors.grey.shade400),
// //                                 border: InputBorder.none,
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                     const SizedBox(height: 20),
// //                     // Continue Button
// //                     ElevatedButton(
// //                       onPressed: () => Navigator.push(context,MaterialPageRoute(builder: (context)=> OTPScreen())),
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: const Color(0XFF9C9C9C),
// //                         minimumSize: const Size(double.infinity, 54),
// //                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //                         elevation: 0,
// //                       ),
// //                       child: const Text(
// //                         "Continue",
// //                         style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
// //                       ),
// //                     ),
// //                     const SizedBox(height: 20),
// //                     // Privacy Policy
// //                     RichText(
// //                       textAlign: TextAlign.center,
// //                       text: TextSpan(
// //                         style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey),
// //                         children: const [
// //                           TextSpan(text: "By continuing, you agree to our "),
// //                           TextSpan(text: "Terms of service", style: TextStyle(decoration: TextDecoration.underline)),
// //                           TextSpan(text: " & "),
// //                           TextSpan(text: "Privacy policy", style: TextStyle(decoration: TextDecoration.underline)),
// //                         ],
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //
// //             Positioned(
// //               top: -60,
// //               child: GestureDetector(
// //                 onTap: () => Navigator.pop(context),
// //                 child: Container(
// //                   padding: const EdgeInsets.all(8),
// //                   decoration: const BoxDecoration(
// //                     color: Colors.black,
// //                     shape: BoxShape.circle,
// //                   ),
// //                   child: const Icon(
// //                     Icons.close,
// //                     color: Colors.white,
// //                     size: 28,
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ],
// //         );
// //       },
// //     );
// //   }
// // }
// //
//
//
// import 'package:flutter/cupertino.dart';
//
// class OTPScreen extends StatelessWidget {
//   const OTPScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     // Getting screen dimensions
//     final double screenHeight = MediaQuery.of(context).size.height;
//     final double screenWidth = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         leading: GestureDetector(
//           onTap: (){
//             Navigator.pop(context);
//           },
//           child: CircleAvatar(backgroundColor: Colors.white,
//               child: const Icon(Icons.arrow_back, color: Colors.black)),
//         ),
//         title: const Text("OTP verification", style: TextStyle(color: Colors.black87,fontSize: 20,
//             fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: Padding(
//         // Responsive horizontal padding (6% of screen width)
//         padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
//         child: Column(
//           children: [
//             SizedBox(height: screenHeight * 0.05), // 5% of screen height
//             const Text(
//               "We've sent a verification code to",
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 18, color: Colors.black),
//             ),
//             const Text(
//               "+91 ---------",
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: screenHeight * 0.05),
//
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _otpBox(context, "-"),
//                 _otpBox(context, "-"),
//                 _otpBox(context, "-"),
//                 _otpBox(context, "-"),
//               ],
//             ),
//
//             SizedBox(height: screenHeight * 0.04),
//             Text(
//               "Resend OTP in --",
//               style: TextStyle(color: Colors.grey.shade700,fontSize: 15),
//             ),
//             SizedBox(height: 320,),
//             SizedBox(
//               width: 180,
//               height: 55,
//               child: ElevatedButton(
//                 onPressed: () {},
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.grey.shade100,
//                   elevation: 0,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 ),
//                 child: const Text("Login Successful", style: TextStyle(color: Colors.white, fontSize: 16)),
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.05),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _otpBox(BuildContext context, String digit) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//
//     return Container(
//       // Each box is roughly 15% of screen width
//       width: screenWidth * 0.15,
//       height: screenWidth * 0.18,
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Center(
//         child: Text(
//           digit,
//           style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//         ),
//       ),
//     );
//   }
//  }
//  //and ye otp screen hai isme node js me modal caslss contrller class and routes class create ke ke do


//
// import 'dart:async';
// import 'package:dowld/features/widgets/showModalBottomNumberSheet.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../../cubit/authState/authState.dart';
// import '../../cubit/cubitState/cubitState.dart';
// import '../../repository/userRepository.dart';
// import '../contant/bottomNavigationBar.dart';
// import 'package:dowld/main.dart';
//
// class BlinkitLoginScreen extends StatefulWidget {
//   const BlinkitLoginScreen({super.key});
//
//   @override
//   _BlinkitLoginScreenState createState() => _BlinkitLoginScreenState();
// }
//
// class _BlinkitLoginScreenState extends State<BlinkitLoginScreen> {
//   late ScrollController _scrollController1;
//   late ScrollController _scrollController2;
//   late ScrollController _scrollController3;
//   Timer? _timer;
//
//   String? userName;
//   String? userPhone;
//
//   final List<String> productImages = [
//     'assets/images/banana.png',
//     'assets/images/image 2.png',
//     'assets/images/image 3.png',
//     'assets/images/image 4.png',
//     'assets/images/image 5.png',
//     'assets/images/image 6.png',
//     'assets/images/image 7.png',
//     'assets/images/image 8.png',
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _loadUserData();   // ← User data load kar rahe hain
//
//     _scrollController1 = ScrollController();
//     _scrollController2 = ScrollController(initialScrollOffset: 100);
//     _scrollController3 = ScrollController();
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _startAutoScroll();
//     });
//   }
//
//   // User ka naam aur number SharedPreferences se laao
//   Future<void> _loadUserData() async {
//     setState(() {
//       userName = prefs.getString('userName') ?? "User";
//       userPhone = prefs.getString('userPhone') ?? "XXXXXXXXXX";
//     });
//   }
//
//   void _startAutoScroll() {
//     _timer = Timer.periodic(const Duration(milliseconds: 45), (timer) {
//       if (!mounted) return;
//       void scroll(ScrollController controller, double speed) {
//         if (controller.hasClients && controller.position.hasContentDimensions) {
//           double maxScroll = controller.position.maxScrollExtent;
//           double currentOffset = controller.offset;
//           if (currentOffset >= maxScroll) {
//             controller.jumpTo(0);
//           } else {
//             controller.jumpTo(currentOffset + speed);
//           }
//         }
//       }
//       scroll(_scrollController1, 1.0);
//       scroll(_scrollController2, 1.9);
//       scroll(_scrollController3, 1.0);
//     });
//   }
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     _scrollController1.dispose();
//     _scrollController2.dispose();
//     _scrollController3.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => AuthCubit(userRepository: UserRepository()),
//       child: BlocListener<AuthCubit, AuthState>(
//         listener: (context, state) {
//           if (state is AuthSuccess) {
//             // User data save kar rahe hain
//             prefs.setString('userName', state.user.fullName);
//             prefs.setString('userPhone', state.user.phone ?? ""); // agar phone model mein hai
//
//             prefs.setBool('isLoggedIn', true);
//
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text("Login Successful! Welcome ${state.user.fullName}")),
//             );
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (context) => const HomeScreenExample()),
//             );
//           } else if (state is AuthError) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text(state.message), backgroundColor: Colors.red),
//             );
//           }
//         },
//         child: Scaffold(
//           backgroundColor: Colors.white,
//           body: Padding(
//             padding: const EdgeInsets.all(4.0),
//             child: Stack(
//               children: [
//                 // Scrolling Background
//                 SizedBox(
//                   height: MediaQuery.of(context).size.height * 0.45,
//                   child: SingleChildScrollView(
//                     child: Column(
//                       children: [
//                         const SizedBox(height: 40),
//                         _buildScrollingRow(_scrollController1),
//                         const SizedBox(height: 10),
//                         _buildScrollingRow(_scrollController2),
//                         const SizedBox(height: 10),
//                         _buildScrollingRow(_scrollController3),
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 // Skip Login
//                 Positioned(
//                   top: 50,
//                   right: 15,
//                   child: GestureDetector(
//                     onTap: () {
//                       prefs.setBool('isLoggedIn', true);
//                       Navigator.pushReplacement(
//                         context,
//                         MaterialPageRoute(builder: (_) => const HomeScreenExample()),
//                       );
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.9),
//                         borderRadius: BorderRadius.circular(20),
//                         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)],
//                       ),
//                       child: Text("Skip login",
//                           style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
//                     ),
//                   ),
//                 ),
//
//                 // Main Content
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     children: [
//                       SizedBox(height: MediaQuery.of(context).size.height * 0.40),
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
//                         decoration: const BoxDecoration(
//                           color: Colors.transparent,
//                           borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
//                         ),
//                         child: Column(
//                           children: [
//                             // Blinkit Logo (same)
//                             Container(
//                               width: 60,
//                               height: 60,
//                               decoration: BoxDecoration(color: const Color(0xFFEFE135), borderRadius: BorderRadius.circular(16)),
//                               child: Center(
//                                 child: RichText(
//                                   text: TextSpan(
//                                     text: "blink",
//                                     style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
//                                     children: const [
//                                       TextSpan(text: "it", style: TextStyle(fontWeight: FontWeight.w400, color: Color(0XFF269237))),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(height: 15),
//                             Text("India’s last minute app", style: GoogleFonts.poppins(fontWeight: FontWeight.w800, fontSize: 22)),
//                           ],
//                         ),
//                       ),
//
//                       // User Info Card
//                       Container(
//                         width: double.infinity,
//                         height: 225,
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(10),
//                           boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)],
//                         ),
//                         child: SingleChildScrollView(
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Text(userName ?? "User", style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 15)),
//                               Text(
//                                 userPhone ?? "XXXXXXXXXX",
//                                 style: GoogleFonts.poppins(fontWeight: FontWeight.w700, color: Colors.grey, fontSize: 14),
//                               ),
//                               const SizedBox(height: 15),
//
//                               // Login Button (Zomato style)
//                               BlocBuilder<AuthCubit, AuthState>(
//                                 builder: (context, state) {
//                                   return ElevatedButton(
//                                     onPressed: state is AuthLoading
//                                         ? null
//                                         : () {
//                                       context.read<AuthCubit>().login(
//                                         userName ?? "User",
//                                         userPhone ?? "",
//                                         true,
//                                       );
//                                     },
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: const Color(0xFFD11D2A),
//                                       minimumSize: const Size(double.infinity, 50),
//                                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                                     ),
//                                     child: state is AuthLoading
//                                         ? const CircularProgressIndicator(color: Colors.white)
//                                         : Row(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       children: [
//                                         const Text("Login with ", style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white)),
//                                         Image.asset("assets/images/zomatoText.png", width: 73, height: 15.44),
//                                       ],
//                                     ),
//                                   );
//                                 },
//                               ),
//
//                               const SizedBox(height: 8),
//                               const Text(
//                                 "Access your saved addresses from Zomato automatically!",
//                                 textAlign: TextAlign.center,
//                                 style: TextStyle(fontSize: 10, color: Color(0XFF9C9C9C)),
//                               ),
//                               const SizedBox(height: 32),
//
//                               GestureDetector(
//                                 onTap: () => LoginWidgets.showPhoneLoginSheet(context),
//                                 child: Text(
//                                   "or login with phone number",
//                                   style: GoogleFonts.poppins(fontWeight: FontWeight.w400, fontSize: 14, color: const Color(0XFF269237)),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildScrollingRow(ScrollController controller) {
//     return SizedBox(
//       height: 90,
//       child: ListView.builder(
//         controller: controller,
//         scrollDirection: Axis.horizontal,
//         physics: const NeverScrollableScrollPhysics(),
//         itemExtent: 106,
//         itemCount: 1000,
//         itemBuilder: (context, index) {
//           return Container(
//             width: 90,
//             margin: const EdgeInsets.symmetric(horizontal: 8),
//             decoration: BoxDecoration(
//               color: Colors.blue.shade50,
//               borderRadius: BorderRadius.circular(18),
//             ),
//             padding: const EdgeInsets.all(12),
//             child: Image.asset(productImages[index % productImages.length], fit: BoxFit.contain),
//           );
//         },
//       ),
//     );
//   }


//dark mode screen signUp
//
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../../contant/bottomNavigationBar.dart';
// import '../../cubit/authState/authState.dart';
// import '../../cubit/authState/otpState.dart' hide AuthError;
// import '../../cubit/cubitState/cubitState.dart';
// import '../../cubit/cubitState/otpCubit.dart';
// import '../../repository/userRepository.dart';
// import 'package:dowld/main.dart';
//
// import '../otpScreen.dart';
//
// class BlinkitSignUpScreen extends StatefulWidget {
//   const BlinkitSignUpScreen({super.key});
//
//   @override
//   _BlinkitSignUpScreenState createState() => _BlinkitSignUpScreenState();
// }
//
// class _BlinkitSignUpScreenState extends State<BlinkitSignUpScreen> {
//   final TextEditingController phoneController = TextEditingController();
//
//   late ScrollController _scrollController1;
//   late ScrollController _scrollController2;
//   late ScrollController _scrollController3;
//   late ScrollController _scrollController4;
//   Timer? _timer;
//
//   final List<String> productImages = [
//     'assets/images/banana.png',
//     'assets/images/image 2.png',
//     'assets/images/image 3.png',
//     'assets/images/image 4.png',
//     'assets/images/image 5.png',
//     'assets/images/image 6.png',
//     'assets/images/image 7.png',
//     'assets/images/image 8.png',
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _scrollController1 = ScrollController();
//     _scrollController2 = ScrollController(initialScrollOffset: 100);
//     _scrollController3 = ScrollController();
//     _scrollController4 = ScrollController();
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _startAutoScroll();
//     });
//   }
//
//   void _startAutoScroll() {
//     _timer = Timer.periodic(const Duration(milliseconds: 45), (timer) {
//       if (!mounted) return;
//
//       void scroll(ScrollController controller, double speed) {
//         if (controller.hasClients && controller.position.hasContentDimensions) {
//           double maxScroll = controller.position.maxScrollExtent;
//           double currentOffset = controller.offset;
//
//           if (currentOffset >= maxScroll - 50) {
//             controller.jumpTo(0);
//           } else {
//             controller.jumpTo(currentOffset + speed);
//           }
//         }
//       }
//
//       scroll(_scrollController1, 1.0);
//       scroll(_scrollController2, 1.0);
//       scroll(_scrollController3, 1.0);
//       scroll(_scrollController4, 1.0);
//     });
//   }
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     _scrollController1.dispose();
//     _scrollController2.dispose();
//     _scrollController3.dispose();
//     _scrollController4.dispose();
//     phoneController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => AuthCubit(userRepository: UserRepository()),
//       child: MultiBlocListener(
//         listeners: [
//           BlocListener<AuthCubit, AuthState>(
//             listener: (context, state) {
//               if (state is AuthSuccess) {
//                 prefs.setBool('isLoggedIn', true);
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text("Login Successful! Welcome ${state.user.fullName}")),
//                 );
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (context) => const HomeScreenExample()),
//                 );
//               } else if (state is AuthError) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text(state.message), backgroundColor: Colors.red),
//                 );
//               }
//             },
//           ),
//           BlocListener<OtpCubit, OtpState>(
//             listener: (context, state) {
//               if (state is OtpCodeSent) {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => BlocProvider.value(
//                       value: context.read<OtpCubit>(),
//                       child: OTPScreen(phoneNumber: phoneController.text),
//                     ),
//                   ),
//                 );
//               } else if (state is OtpError) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text(state.message), backgroundColor: Colors.red),
//                 );
//               }
//             },
//           ),
//         ],
//         child: Scaffold(
//           backgroundColor: const Color(0xFF0F0F0F), // Dark background
//           body: Stack(
//             children: [
//               // Scrolling Products Background
//               SizedBox(
//                 height: MediaQuery.of(context).size.height * 0.58,
//                 child: SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 50),
//                       _buildScrollingRow(_scrollController1),
//                       const SizedBox(height: 12),
//                       _buildScrollingRow(_scrollController2),
//                       const SizedBox(height: 12),
//                       _buildScrollingRow(_scrollController3),
//                       const SizedBox(height: 12),
//                       _buildScrollingRow(_scrollController4),
//                     ],
//                   ),
//                 ),
//               ),
//
//               // Blur Overlay (Frosted Glass Effect)
//               Positioned.fill(
//                 child: Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         Colors.transparent,
//                         Colors.black.withOpacity(0.85),
//                       ],
//                       stops: const [0.4, 0.75],
//                     ),
//                   ),
//                 ),
//               ),
//
//               // Skip Login Button
//               Positioned(
//                 top: 50,
//                 right: 15,
//                 child: GestureDetector(
//                   onTap: () {
//                     prefs.setBool('isLoggedIn', true);
//                     Navigator.pushReplacement(
//                       context,
//                       MaterialPageRoute(builder: (context) => const HomeScreenExample()),
//                     );
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.15),
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(color: Colors.white.withOpacity(0.2)),
//                     ),
//                     child: Text(
//                       "Skip login",
//                       style: GoogleFonts.poppins(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//
//               // Bottom Login Sheet
//               SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     SizedBox(height: MediaQuery.of(context).size.height * 0.53),
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
//                       decoration: const BoxDecoration(
//                         color: Color(0xFF0F0F0F),
//                         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//                       ),
//                       child: Column(
//                         children: [
//                           // Blinkit Logo
//                           Container(
//                             width: 62,
//                             height: 62,
//                             decoration: BoxDecoration(
//                               color: const Color(0xFFEFE135),
//                               borderRadius: BorderRadius.circular(16),
//                             ),
//                             child: Center(
//                               child: RichText(
//                                 text: TextSpan(
//                                   text: "blink",
//                                   style: GoogleFonts.poppins(
//                                     fontSize: 19,
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.black,
//                                     letterSpacing: -0.5,
//                                   ),
//                                   children: [
//                                     TextSpan(
//                                       text: "it",
//                                       style: GoogleFonts.poppins(
//                                         fontWeight: FontWeight.w400,
//                                         fontSize: 19,
//                                         color: const Color(0XFF269237),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//
//                           const SizedBox(height: 18),
//                           Text(
//                             "India’s last minute app",
//                             style: GoogleFonts.poppins(
//                               fontWeight: FontWeight.w800,
//                               fontSize: 23,
//                               color: Colors.white,
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             "Log In or Sign Up",
//                             style: GoogleFonts.poppins(
//                               fontWeight: FontWeight.w400,
//                               fontSize: 16,
//                               color: Colors.white70,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     // Phone Input
//                     Container(
//                       color: const Color(0xFF0F0F0F),
//                       padding: const EdgeInsets.symmetric(horizontal: 24),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.grey.shade900,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Row(
//                           children: [
//                             const Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 16),
//                               child: Text(
//                                 "+91",
//                                 style: TextStyle(
//                                   fontSize: 17,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ),
//                             Expanded(
//                               child: TextField(
//                                 controller: phoneController,
//                                 keyboardType: TextInputType.phone,
//                                 style: const TextStyle(color: Colors.white),
//                                 decoration: InputDecoration(
//                                   hintText: "Enter mobile number",
//                                   hintStyle: TextStyle(color: Colors.grey.shade500),
//                                   border: InputBorder.none,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 16),
//
//                     // Continue Button
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 24),
//                       child: BlocBuilder<OtpCubit, OtpState>(
//                         builder: (context, state) {
//                           return ElevatedButton(
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: const Color(0xFFEFE135),
//                               minimumSize: const Size(double.infinity, 56),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               elevation: 0,
//                             ),
//                             onPressed: state is OtpLoading
//                                 ? null
//                                 : () {
//                               if (phoneController.text.length == 10) {
//                                 context.read<OtpCubit>().sendOTP(phoneController.text);
//                               } else {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(
//                                     content: Text("Please enter a valid 10 digit number"),
//                                     backgroundColor: Colors.red,
//                                   ),
//                                 );
//                               }
//                             },
//                             child: state is OtpLoading
//                                 ? const CircularProgressIndicator(color: Colors.black)
//                                 : const Text(
//                               "Continue",
//                               style: TextStyle(
//                                 color: Colors.black,
//                                 fontSize: 17,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//
//                     const SizedBox(height: 20),
//                     Text(
//                       "By continuing, you agree to our Terms of service & Privacy policy",
//                       textAlign: TextAlign.center,
//                       style: GoogleFonts.poppins(
//                         fontSize: 12,
//                         color: Colors.white54,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildScrollingRow(ScrollController controller) {
//     return SizedBox(
//       height: 95,
//       child: ListView.builder(
//         controller: controller,
//         scrollDirection: Axis.horizontal,
//         physics: const NeverScrollableScrollPhysics(),
//         itemExtent: 108,
//         itemCount: 1000,
//         itemBuilder: (context, index) {
//           return Container(
//             margin: const EdgeInsets.symmetric(horizontal: 8),
//             decoration: BoxDecoration(
//               color: const Color(0xFF1C1C1C), // Dark card
//               borderRadius: BorderRadius.circular(18),
//             ),
//             padding: const EdgeInsets.all(12),
//             child: Image.asset(
//               productImages[index % productImages.length],
//               fit: BoxFit.contain,
//               errorBuilder: (context, error, stackTrace) =>
//               const Icon(Icons.fastfood, color: Colors.grey),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }