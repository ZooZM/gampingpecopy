import 'package:gamingpe/featurs/onboarding/repositories/get_app_version_repo.dart';

import '../../networking/api_service.dart';

class GetAppVersionFromDBUseCase {
  final ApiService apiService;

  GetAppVersionFromDBUseCase({required this.apiService});
  call() async {
    return await apiService.checkVersion();
  }
}

class GetAppVersionUseCase {
  final GetAppVersionRepo getAppVersionRepo;
  GetAppVersionUseCase({required this.getAppVersionRepo});
  call() async {
    return await getAppVersionRepo.getAppVersion();
  }
}
