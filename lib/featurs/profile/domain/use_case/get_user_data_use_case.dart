



import '../../../auth/domain/repositories/auth_repo.dart';

class GetUserDataUseCase {
  final AuthenticationRepository _repository;

  GetUserDataUseCase({required AuthenticationRepository repository}) : _repository = repository;


  Future<void> call() {
    return _repository.getUserData( );
  }
}