import '../../../../networking/network_state.dart';
import '../entities/user_entity.dart';

abstract class AuthenticationRepository {
  Future<NetworkState<UserLoginModel>> login({
    required String mobile,
    required String passcode,
  });
  Future<void> saveToken({required String token});

  Future<void> saveApiSecret({required String apiSecret});
  Future<void> saveApiKey({required String apiKey});

  Future<String?> getToken();
  Future<String?> getUserData();
  Future<bool?> isAgent();
  Future<bool?> getIsAdminData();
  Future<String?> getApiSecret();
  Future<String?> getApiKey();
}
