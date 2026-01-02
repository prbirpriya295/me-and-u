import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repository/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>(() => AuthRepository());

// bool = loading state
final authControllerProvider =
StateNotifierProvider<AuthController, bool>(() => AuthController());

class AuthController extends StateNotifier<bool> {
  AuthController() : super(false);

  final repo = AuthRepository();

  // SEND OTP
  Future<void> sendOtp({
    required BuildContext context,
    required String phone,
  }) async {
    state = true;

    await repo.sendOtp(
      phoneNumber: phone,
      onCodeSent: (verificationId) {
        state = false;
        Navigator.pushNamed(context, '/otp', arguments: phone);
      },
      onError: (error) {
        state = false;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error)));
      },
    );
  }

  // VERIFY OTP
  Future<void> verifyOtp({
    required BuildContext context,
    required String otp,
  }) async {
    state = true;

    try {
      final user = await repo.verifyOtp(otp);

      if (user != null) {
        state = false;
        Navigator.pushReplacementNamed(context, '/home');
      }
    } catch (e) {
      state = false;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid OTP")),
      );
    }
  }
}
