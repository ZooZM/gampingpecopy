import '../entities/user_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheUserModelUseCase {
  Future call({required UserLoginModel user}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString('userModel', user.toMap());
  }
}

class GetCachedUserDataUseCase {
  GetCachedUserDataUseCase();
  call() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String jsn = prefs.get('userModel') as String;
    return Future.value(UserLoginModel.fromMap(jsn));
  }
}
