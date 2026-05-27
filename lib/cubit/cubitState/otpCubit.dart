import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repository/otpVerifyRepo.dart';
import '../authState/otpState.dart';

class OtpCubit extends Cubit<OtpState> {
  final OtpRepository repository;

  OtpCubit(this.repository) : super(OtpInitial());

  void sendOTP(String phoneNumber) async {
    emit(OtpLoading());
    try {
      final success = await repository.requestOTP(phoneNumber);
      if (success) {
        emit(OtpCodeSent());
      } else {
        emit(OtpError("OTP bhejne mein dikat hui"));
      }
    } catch (e) {
      emit(OtpError(e.toString()));
    }
  }

  void verifyOTP(String phoneNumber, String otp) async {
    emit(OtpLoading());
    try {
      final user = await repository.verifyOTP(phoneNumber, otp);
      emit(OtpAuthenticated(user));
    } catch (e) {
      emit(OtpError("OTP galat hai!"));
    }
  }
}