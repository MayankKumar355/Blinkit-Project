// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/foundation.dart' show kIsWeb; // Web check karne ke liye mandatory hai
// import '../../contant/bottomNavigationBar.dart';
// import 'package:dowld/main.dart';
// import 'package:firebase_auth_platform_interface/firebase_auth_platform_interface.dart';
// import '../features/otpScreen.dart';
//
// class FirebaseServices {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   static ConfirmationResult? _webConfirmationResult;
//
//   void _navigateToHome(BuildContext context) {
//     prefs.setBool('isLoggedIn', true);
//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (context) => const HomeScreenExample()),
//           (route) => false,
//     );
//   }
//
//   Future<void> sendFirebaseOTP({
//     required BuildContext context,
//     required String phoneNumber,
//     required Function(bool) setLoading,
//   }) async {
//     if (phoneNumber.length != 10) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please enter a valid 10 digit number"), backgroundColor: Colors.red),
//       );
//       return;
//     }
//     setLoading(true);
//     try {
//       if (kIsWeb) {
//         _webConfirmationResult = await _auth.signInWithPhoneNumber(
//           "+91$phoneNumber",
//           RecaptchaVerifier(
//             auth: FirebaseAuthPlatform.instance,
//             container: 'recaptcha-container',
//             size: RecaptchaVerifierSize.normal,
//           ),
//         );
//         setLoading(false);
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => OTPScreen(
//               phoneNumber: phoneNumber,
//               verificationId: "WEB_USER",
//             ),
//           ),
//         );
//       } else {
//         await _auth.verifyPhoneNumber(
//           phoneNumber: "+91$phoneNumber",
//           verificationCompleted: (PhoneAuthCredential credential) async {
//             await _auth.signInWithCredential(credential);
//             setLoading(false);
//             _navigateToHome(context);
//           },
//           verificationFailed: (FirebaseAuthException e) {
//             setLoading(false);
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text(e.message ?? "Verification Failed"), backgroundColor: Colors.red),
//             );
//           },
//           codeSent: (String verificationId, int? resendToken) {
//             setLoading(false);
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (_) => OTPScreen(
//                   phoneNumber: phoneNumber,
//                   verificationId: verificationId,
//                 ),
//               ),
//             );
//           },
//           codeAutoRetrievalTimeout: (String verificationId) {},
//         );
//       }
//     } catch (e) {
//       setLoading(false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
//       );
//     }
//   }
//
//   Future<void> verifyFirebaseOTP({
//     required BuildContext context,
//     required String verificationId,
//     required String fullOtp,
//     required Function(bool) setLoading,
//   }) async {
//     if (fullOtp.length != 6) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please enter a valid 6 digit OTP"), backgroundColor: Colors.red),
//       );
//       return;
//     }
//
//     setLoading(true);
//
//     try {
//       if (kIsWeb && _webConfirmationResult != null) {
//         // WEB KE LIYE OTP VERIFICATION
//         await _webConfirmationResult!.confirm(fullOtp);
//         setLoading(false);
//         _navigateToHome(context);
//       } else {
//         PhoneAuthCredential credential = PhoneAuthProvider.credential(
//           verificationId: verificationId,
//           smsCode: fullOtp,
//         );
//         await _auth.signInWithCredential(credential);
//         setLoading(false);
//         _navigateToHome(context);
//       }
//     } catch (e) {
//       setLoading(false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Invalid OTP or Verification Failed: $e"), backgroundColor: Colors.red),
//       );
//     }
//   }
// }