import '../repositories/auth_repo.dart';

class GetTokenUseCase {
  final AuthenticationRepository _repository;

  GetTokenUseCase({required AuthenticationRepository repository})
    : _repository = repository;

  Future<String?> call() {
    return _repository.getToken();
  }
}

class GetIsAgentUseCase {
  final AuthenticationRepository _repository;

  GetIsAgentUseCase({required AuthenticationRepository repository})
    : _repository = repository;

  call() {
    return _repository.isAgent();
  }
}

class GetUseNameUseCase {
  final AuthenticationRepository _repository;

  GetUseNameUseCase({required AuthenticationRepository repository})
    : _repository = repository;
  call() {
    return _repository.getUserData();
  }
}

class GetIsAdminUseCase {
  final AuthenticationRepository _repository;

  GetIsAdminUseCase({required AuthenticationRepository repository})
    : _repository = repository;

  call() {
    return _repository.getIsAdminData();
  }
}

//getApiSecret
class GetApiSecretUseCase {
  final AuthenticationRepository _repository;
  GetApiSecretUseCase({required AuthenticationRepository repository})
    : _repository = repository;
  call() {
    return _repository.getApiSecret();
  }
}

//getApiKey
class GetApiKeyUseCase {
  final AuthenticationRepository _repository;
  GetApiKeyUseCase({required AuthenticationRepository repository})
    : _repository = repository;
  call() {
    return _repository.getApiKey();
  }
}
