import 'package:flutter_bloc/flutter_bloc.dart';

class NavigationCubit extends Cubit<int> {
  NavigationCubit() : super(0); // Index par défaut : Accueil

  void setPage(int index) => emit(index);
}
