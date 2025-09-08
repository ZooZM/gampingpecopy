import '../../../../../networking/api_service.dart';
import '../../../../../networking/network_state.dart';
import '../../../domain/entities/user_entity.dart';

abstract class AuthenticationRemoteDataSource {
  Future<NetworkState<UserLoginModel>> login({
    required String mobile,
    required String passcode,
  });
}

class AuthenticationRemoteDataSourceImpl
    implements AuthenticationRemoteDataSource {
  final ApiService consumer;

  AuthenticationRemoteDataSourceImpl({required this.consumer});

  @override
  Future<NetworkState<UserLoginModel>> login({
    required String mobile,
    required String passcode,
  }) async {
    return await consumer.login(name: mobile, password: passcode);
  }
}
