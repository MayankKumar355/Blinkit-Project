import 'package:dowld/repository/userRepository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dowld/cubit/authState/authState.dart';
import 'package:dowld/modal/userModal.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Ye import add karein

class AuthCubit extends Cubit<AuthState> {
  final UserRepository userRepository;

  AuthCubit({required this.userRepository }) : super(AuthInitial());

  void login(String name, String phone, bool isZomato) async {
    emit(AuthLoading());
    try {
      final userRequest = UserModel(
        fullName: name,
        phoneNumber: phone,
        isZomatoUser: isZomato,
      );

      final loggedInUser = await userRepository.loginUser(userRequest);

      // --- NEW DATA SAVING LOGIC ---
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('userName', loggedInUser.fullName);
      await prefs.setString('userPhone', loggedInUser.phoneNumber);
      // -----------------------------

      emit(AuthSuccess(loggedInUser));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}