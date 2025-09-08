import '../repositories/auth_repo.dart';

class SaveTokenUseCase {
  final AuthenticationRepository _repository;

  SaveTokenUseCase({required AuthenticationRepository repository}) : _repository = repository;


  Future<void> call({required String token}) {
    return _repository.saveToken(token:token);
  }
}

//saveApiSecret
 class SaveApiSecretUseCase {
  final AuthenticationRepository _repository;
  SaveApiSecretUseCase({required AuthenticationRepository repository}) : _repository = repository;
  Future<void> call({required String apiSecret}) {
    return _repository.saveApiSecret(apiSecret:apiSecret);
  }
 }


 //saveApiKey
 class SaveApiKeyUseCase {
  final AuthenticationRepository _repository;
  SaveApiKeyUseCase({required AuthenticationRepository repository}) : _repository = repository;
  Future<void> call({required String apiKey}) {
    return _repository.saveApiKey(apiKey:apiKey);
  }
}