import 'package:dowld/modal/otpverifyModal.dart';

abstract class OtpState {}

class OtpInitial extends OtpState {}
class OtpLoading extends OtpState {}
class OtpCodeSent extends OtpState {} // Jab OTP chala jaye
class OtpAuthenticated extends OtpState {
  final OtpModal user;
  OtpAuthenticated(this.user);
}
class OtpError extends OtpState {
  final String message;
  OtpError(this.message);
}