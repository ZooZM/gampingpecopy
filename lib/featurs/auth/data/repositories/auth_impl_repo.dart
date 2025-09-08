import '../../../../networking/network_state.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repo.dart';
import '../data_sources/local_data_source/local_data_source.dart';
import '../data_sources/remote_data_source/remote_data_source.dart';

class AuthenticationRepositoryImpl implements AuthenticationRepository {
  final AuthenticationRemoteDataSource _remoteDataSource;
  final AuthenticationLocalDataSource _localDataSource;

  AuthenticationRepositoryImpl({
    required AuthenticationRemoteDataSource remoteDataSource,
    required AuthenticationLocalDataSource localDataSource,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource;

  @override
  Future<NetworkState<UserLoginModel>> login({
    required String mobile,
    required String passcode,
  }) async {
    return await _remoteDataSource.login(mobile: mobile, passcode: passcode);
  }

  @override
  Future<void> saveToken({required String token}) {
    return _localDataSource.saveToken(token: token);
  }

  @override
  Future<void> saveApiSecret({required String apiSecret}) {
    return _localDataSource.saveApiSecret(apiSecret: apiSecret);
  }

  @override
  Future<void> saveApiKey({required String apiKey}) {
    return _localDataSource.saveApiKey(apiKey: apiKey);
  }

  @override
  Future<String?> getToken() {
    return _localDataSource.getToken();
  }

  @override
  isAgent() async {
    return _localDataSource.isAgent();
  }

  @override
  getUserData() async {
    return await _localDataSource.getUserData();
  }

  @override
  Future<bool?> getIsAdminData() {
    return _localDataSource.isAdmin();
  }

  @override
  Future<String?> getApiKey() async {
    return _localDataSource.getApiKey();
  }

  @override
  Future<String?> getApiSecret() async {
    return _localDataSource.getApiSecret();
  }
}
