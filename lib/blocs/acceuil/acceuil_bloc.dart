import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yatastaff/blocs/acceuil/accueil.dart';


class AcceuilBloc extends Bloc<AcceuilEvent, AcceuilState> {
  AcceuilBloc() : super(AcceuilInitial()) {
    on<LoadAcceuilData>((event, emit) async {
      emit(AcceuilLoading());
      await Future.delayed(const Duration(seconds: 2)); // simulation API
      emit(AcceuilLoaded("Bienvenue sur l'application YataStaff 🎉"));
    });
  }
}
