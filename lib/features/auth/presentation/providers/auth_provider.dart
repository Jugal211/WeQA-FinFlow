import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/auth_service.dart';

// Auth state provider
final authStateProvider = StreamProvider<User?>((ref) {
  try {
    return AuthService.authStateChanges;
  } catch (e) {
    // If Firebase is not initialized, return a stream with null user
    return Stream.value(null);
  }
});

// Auth loading provider
final authLoadingProvider = StateProvider<bool>((ref) => false);

// Auth controller provider
final authControllerProvider = AsyncNotifierProvider<AuthController, void>(
  () => AuthController(),
);

class AuthController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {
    // Initial build - no operation needed
  }

  Future<void> signInWithEmailPassword(String email, String password) async {
    state = const AsyncLoading();
    try {
      await AuthService.signInWithEmailPassword(
        email: email,
        password: password,
      );
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  Future<void> signUpWithEmailPassword({
    required String email,
    required String password,
    required String displayName,
  }) async {
    state = const AsyncLoading();
    try {
      await AuthService.signUpWithEmailPassword(
        email: email,
        password: password,
        displayName: displayName,
      );
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();
    try {
      await AuthService.signInWithGoogle();
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  Future<void> signInWithApple() async {
    state = const AsyncLoading();
    try {
      await AuthService.signInWithApple();
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    state = const AsyncLoading();
    try {
      await AuthService.sendPasswordResetEmail(email);
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  Future<void> signOut() async {
    state = const AsyncLoading();
    try {
      await AuthService.signOut();
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}