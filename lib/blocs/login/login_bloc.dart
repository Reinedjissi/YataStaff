import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yatastaff/blocs/login/login.dart';


class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<LoginSubmitted>((event, emit) async {
      emit(const LoginState(isLoading: true));
      await Future.delayed(const Duration(seconds: 2)); // Simulation backend

      if (event.email == "admin@yata.com" && event.password == "1234") {
        emit(const LoginState()); // succès
      } else {
        emit(const LoginState(error: "Identifiants incorrects"));
      }
    });
  }
}
