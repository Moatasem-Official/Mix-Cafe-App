import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefCubit extends Cubit<SharedPreferences?> {
  SharedPrefCubit() : super(null) {
    initPrefs();
  }

  void loadPrefs(SharedPreferences prefs) {
    emit(prefs);
  }

  Future<void> initPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    emit(prefs);
  }

  Future<void> setOnBoardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onBoardingSeen', true);
    emit(prefs);
  }

  bool get isOnBoardingSeen {
    return state?.getBool('onBoardingSeen') ?? false;
  }
}
