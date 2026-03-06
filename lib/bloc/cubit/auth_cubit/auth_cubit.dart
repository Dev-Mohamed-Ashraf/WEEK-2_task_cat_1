import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:week_tow/services/auth_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService = AuthService();

  AuthCubit() : super(AuthInitial());

  void signUpUser({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      String? result = await _authService.signUpUser(
        name: name,
        email: email,
        phone: phone,
        password: password,
      );

      if (result == "success") {
        emit(AuthSuccess("تم إنشاء الحساب بنجاح، يمكنك تسجيل الدخول الآن"));
      } else {
        emit(AuthError(result ?? "حدث خطأ غير معروف"));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  void loginUser({required String email, required String password}) async {
    emit(AuthLoading());
    try {
      String? result = await _authService.loginUser(
        email: email,
        password: password,
      );

      if (result == "success") {
        emit(AuthSuccess("تم تسجيل الدخول بنجاح"));
      } else {
        emit(AuthError(result ?? "حدث خطأ غير معروف"));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
