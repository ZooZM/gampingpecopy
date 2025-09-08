import '../../../../networking/network_state.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repo.dart';

class LoginUseCase {
  final AuthenticationRepository _repository;

  LoginUseCase({required AuthenticationRepository repository}) : _repository = repository;



  Future<NetworkState<UserLoginModel>> call(
      {required String mobile, required String passcode,  }) {
    return _repository.login(mobile: mobile, passcode: passcode,  );
  }
}