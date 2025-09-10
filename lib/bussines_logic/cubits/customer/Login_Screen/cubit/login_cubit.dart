import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../../data/services/auth/auth_service.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final _authService = AuthService();

  void login(String email, String password) async {
    try {
      emit(LoginLoading());
      await _authService.signInWithEmailAndPassword(
        email.trim(),
        password.trim(),
      );

      await FirebaseAuth.instance.currentUser!.reload();
      User? user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw FirebaseAuthException(code: 'user-not-found');
      }

      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      final role = userDoc.data()?['userRole'];

      if (!userDoc.exists || role != 'customer') {
        await FirebaseAuth.instance.signOut();
        throw FirebaseAuthException(code: 'invalid-credential');
      }

      if (!user.emailVerified) {
        await FirebaseAuth.instance.signOut();
        emit(
          LoginUserNotVerified('Please verify your email before logging in.'),
        );

        // إعادة إرسال التفعيل
        await user.sendEmailVerification();

        return;
      }

      emit(LoginSuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        emit(LoginNoUser('User not found. Please check your email.'));
      } else if (e.code == 'invalid-credential') {
        emit(LoginError('Email or password is incorrect. Please try again.'));
      } else if (e.code == 'user-disabled') {
        emit(LoginError('This user has been disabled.'));
      } else if (e.code == 'too-many-requests') {
        emit(LoginError('Too many requests. Please try again later.'));
      } else if (e.code == 'email-already-in-use') {
        emit(
          LoginError(
            'This email is already in use. Please use a different email.',
          ),
        );
      } else if (e.code == 'invalid-email') {
        emit(LoginError('The email address is not valid.'));
      } else if (e.code == 'operation-not-allowed') {
        emit(
          LoginError('This operation is not allowed. Please contact support.'),
        );
      } else if (e.code == 'network-request-failed') {
        emit(
          LoginError('Network error. Please check your internet connection.'),
        );
      } else if (e.code == 'user-already-exists') {
        emit(LoginError('A user with this email already exists.'));
      } else if (e.code == 'invalid-credential' || e.code == 'wrong-password') {
        emit(
          LoginWrongEmailOrPassword(
            'Wrong email or password. Please try again.',
          ),
        );
      } else {
        emit(
          LoginUnknownError(
            'An unknown error occurred. Please try again later.',
          ),
        );
      }
    } catch (_) {
      emit(LoginError('An error occurred. Please try again later.'));
    }
  }
}
