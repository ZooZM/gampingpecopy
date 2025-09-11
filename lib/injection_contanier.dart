import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:gamingpe/bases/pagination/controller/pagination_controller.dart';
import 'package:gamingpe/core/api/api_consumer.dart';
import 'package:gamingpe/core/api/dio.dart';
import 'package:gamingpe/featurs/Bank_accounts_limited_access/data/data_sources/remote_data_source.dart';
import 'package:gamingpe/featurs/Bank_accounts_limited_access/data/repositories/repo_imp.dart';
import 'package:gamingpe/featurs/Bank_accounts_limited_access/domain/repositories/bank_acc_limit.dart';
import 'package:gamingpe/featurs/Bank_accounts_limited_access/presentation/controller/bank_accounts_cubit.dart';
import 'package:gamingpe/featurs/accounts/presentation/domain/use_case/stop_use_case.dart';
import 'package:gamingpe/featurs/accounts/presentation/manager/accounts_cubit/accounts_cubit.dart';
import 'package:gamingpe/featurs/accounts/presentation/manager/agent_cubit/agent_cubit.dart';
import 'package:gamingpe/featurs/accounts/presentation/manager/banks_names/banks_names_cubit.dart';
import 'package:gamingpe/featurs/complaint/data/data_source/complaint_data_source.dart';
import 'package:gamingpe/featurs/complaint/data/model/complaint_model.dart';
import 'package:gamingpe/featurs/complaint/data/repo/com_repo_imp.dart';
import 'package:gamingpe/featurs/complaint/domain/use_case/add_complain_use_case.dart';
import 'package:gamingpe/featurs/complaint/domain/use_case/complaint_use_case.dart';
import 'package:gamingpe/featurs/complaint/presentation/manager/complaint_cubit.dart';
import 'package:gamingpe/featurs/create_bank_acc/cubit/create_bank_acc_cubit.dart';
import 'package:gamingpe/featurs/create_bank_acc/data/data_source/craet_bank_acc_data_source.dart';
import 'package:gamingpe/featurs/create_bank_acc/data/repo/create_bank_repo_imp.dart';
import 'package:gamingpe/featurs/create_bank_acc/domain/use_case/create_acc_use_case.dart';
import 'package:gamingpe/featurs/home/presentation/manager/home_cubit.dart';
import 'package:gamingpe/featurs/onboarding/repositories/get_app_version_repo.dart';
import 'package:gamingpe/featurs/profile/domain/use_case/get_user_data_use_case.dart';
import 'package:gamingpe/featurs/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:gamingpe/featurs/search/data/data_source/remote_data_source.dart';
import 'package:gamingpe/featurs/search/data/repositories/search_repo_imp.dart';
import 'package:gamingpe/featurs/search/domain/repositories/search_repo.dart';
import 'package:gamingpe/featurs/search/domain/use_cases/use_case.dart';
import 'package:gamingpe/featurs/search/presentaion/manager/search_screen_cubit.dart';
import 'package:gamingpe/featurs/sms_screen/data/data_source/remote_data_source.dart';
import 'package:gamingpe/featurs/sms_screen/domain/repo/sms_repo.dart';
import 'package:gamingpe/featurs/sms_screen/domain/use_cases/sms_use_case.dart';
import 'package:gamingpe/featurs/sms_screen/presentation/manager/sms_cubit.dart';
import 'package:gamingpe/helper/sms/sms_services.dart';
import 'package:gamingpe/widgeta/contex.dart';
import 'package:get_it/get_it.dart';
import 'bases/developer_settings/cubit/developer_cubit.dart';
import 'common/Theme/theme_bloc/theme_bloc.dart';
import 'featurs/auth/data/data_sources/local_data_source/local_data_source.dart';
import 'featurs/auth/data/data_sources/remote_data_source/remote_data_source.dart';
import 'featurs/auth/data/repositories/auth_impl_repo.dart';
import 'featurs/auth/domain/entities/user_entity.dart';
import 'featurs/auth/domain/repositories/auth_repo.dart';
import 'featurs/auth/domain/use_cases/cache_user_model.dart';
import 'featurs/auth/domain/use_cases/get_auth_data.dart';
import 'featurs/auth/domain/use_cases/login_use_case.dart';
import 'featurs/auth/domain/use_cases/save_auth_header_data.dart';
import 'featurs/auth/presentation/manager/login_cubit.dart';
import 'featurs/onboarding/controller/cubit/on_boarding_controller_cubit.dart';
import 'bases/base_use_cases/app_version_use_case.dart';
import 'helper/connectivity.dart';
import 'localization/cubit/localization_cubit.dart';
import 'networking/DioClient.dart';
import 'networking/api_service.dart';
import 'networking/network_service.dart';

final sl = GetIt.instance;

final getIt = sl();

Future<void> init() async {
  sl.registerFactory<Connectivity>(() => Connectivity());
  sl.registerLazySingleton<ConnectivityCubit>(
    () => ConnectivityCubit(sl<Connectivity>()),
  );
  sl.registerLazySingleton(() => Dio());

  sl.registerLazySingleton<DeveloperCubit>(() => DeveloperCubit());
  sl.registerSingleton<DioClient>(DioClient());
  sl.registerSingleton<NetworkService>(NetworkService(sl<DioClient>()));
  sl.registerSingleton<ApiService>(ApiService(sl<NetworkService>()));
  sl.registerLazySingleton<ConText>(() => ConText());
  sl.registerLazySingleton<ThemeBloc>(() => ThemeBloc());
  sl.registerLazySingleton<SendSmsService>(
    () => SendSmsService(
      sendSmsUseCase: sl(),
      getTokenUseCase: sl(),
      getAppVersionUseCase: sl(),
    ),
  );
  sl.registerLazySingleton<LocalizationCubit>(() => LocalizationCubit());

  sl.registerFactory<OnBoardingControllerCubit>(
    () => OnBoardingControllerCubit(
      getTokenUseCase: sl(),
      sendSmsService: sl(),
      getAppVersionUseCase: sl(),
      getAppVersionFromDBUseCase: sl(),
    ),
  );

  ///cubit

  // sl.registerLazySingleton<CreateBankAccCubit>(
  //   () => CreateBankAccCubit(AccountsInitial()),
  // );

  sl.registerLazySingleton<LoginCubit>(
    () => LoginCubit(sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl()),
  );
  sl.registerLazySingleton<HomeCubit>(
    () => HomeCubit(sl(), sl(), UserLoginModel()),
  );
  sl.registerLazySingleton<CreateBankAccounttCubit>(
    () => CreateBankAccounttCubit(
      createAccountUseCase: sl(),
      getUserDataUseCase: sl(),
      getBanksNamesUseCase: sl(),
      createAnAgentUseCase: sl(),
      getAllAgentUseCase: sl(),
    ),
  );

  sl.registerLazySingleton<ProfileCubit>(() => ProfileCubit(sl(), sl()));

  sl.registerLazySingleton<AddComplaintCubit>(() => AddComplaintCubit(sl()));

  // sl.registerLazySingleton<TransactionsCubit>(() => TransactionsCubit(sl()));
  sl.registerLazySingleton<GetAllAgentsCubit>(
    () => GetAllAgentsCubit(getAllAgentUseCase: sl()),
  );

  sl.registerLazySingleton<AccountsCubit>(
    () => AccountsCubit(sl(), sl(), sl()),
  );

  sl.registerLazySingleton<BanksNamesCubit>(() => BanksNamesCubit(sl()));

  sl.registerLazySingleton<BankAccountCubit>(
    () => BankAccountCubit(getBanksUseCase: sl()),
  );

  sl.registerFactory<SearchScreenCubit>(
    () => SearchScreenCubit(sl<SearchScreenUseCase>(), sl()),
  );

  // // Register Cubit
  sl.registerFactory<SmsCubit>(
    () => SmsCubit(
      getSmsUseCase: sl<GetSmsUseCase>(),
      sendSmsUseCase: sl<SendSmsUseCase>(),
    ),
  );

  // ///repo
  sl.registerLazySingleton<AddComplaintRepo>(() => AddComplaintRepoImp(sl()));

  sl.registerLazySingleton<CreateBankRepo>(() => CreateBankRepoImp(sl()));
  //TopRatedRepo
  sl.registerLazySingleton<GetBanksRepo>(() => GetBanksRepoImp(sl()));
  sl.registerLazySingleton<AuthenticationRepository>(
    () => AuthenticationRepositoryImpl(
      localDataSource: sl(),
      remoteDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<SearchRepo>(() => SearchRepoImp(sl()));

  // ///use cases
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(repository: sl()));
  sl.registerLazySingleton<SearchScreenUseCase>(
    () => SearchScreenUseCase(repository: sl()),
  );
  sl.registerLazySingleton<GetUserDataUseCase>(
    () => GetUserDataUseCase(repository: sl()),
  );
  sl.registerLazySingleton<GetAppVersionUseCase>(
    () => GetAppVersionUseCase(getAppVersionRepo: sl()),
  );
  sl.registerLazySingleton<GetAppVersionRepo>(() => GetAppVersionRepoImpl());
  sl.registerLazySingleton<GetBanksNamesUseCase>(
    () => GetBanksNamesUseCase(repo: sl()),
  );
  sl.registerLazySingleton<CreateAnAgentUseCase>(
    () => CreateAnAgentUseCase(repo: sl()),
  );
  sl.registerLazySingleton<GetAllAgentUseCase>(
    () => GetAllAgentUseCase(repo: sl()),
  );
  sl.registerLazySingleton<GetAllFindByVendorOrAgentUseCase>(
    () => GetAllFindByVendorOrAgentUseCase(repo: sl()),
  );

  sl.registerLazySingleton<StopUseCase>(() => StopUseCase(sl()));

  sl.registerLazySingleton<UpdateBankAccUseCase>(
    () => UpdateBankAccUseCase(repo: sl()),
  );

  sl.registerLazySingleton<GetIsAdminUseCase>(
    () => GetIsAdminUseCase(repository: sl()),
  );
  // //
  // //   final CacheUserModelUseCase cacheUserModelUseCase;
  // //   final GetCachedUserDataUseCase getCachedUserDataUseCase;

  sl.registerLazySingleton<GetCachedUserDataUseCase>(
    () => GetCachedUserDataUseCase(),
  );
  sl.registerLazySingleton<AddComplaintUseCase>(
    () => AddComplaintUseCase(sl()),
  );
  sl.registerLazySingleton<CacheUserModelUseCase>(
    () => CacheUserModelUseCase(),
  );

  sl.registerLazySingleton<CreateAccountUseCase>(
    () => CreateAccountUseCase(repository: sl()),
  );

  // /// data source

  sl.registerLazySingleton<GetSearchedItemRemoteDataSource>(
    () => GetSearchedItemRemoteDataSourceImpl(consumer: sl()),
  ); //

  sl.registerLazySingleton<CreateBankAccRemoteDataSource>(
    () => CreateBankAccRemoteDataSourceImpl(consumer: sl()),
  );

  sl.registerLazySingleton<GetBanksRemoteDataSource>(
    () => GetBanksRemoteDataSourceImpl(consumer: sl()),
  );

  sl.registerLazySingleton<AuthenticationLocalDataSource>(
    () => AuthenticationLocalDataSourceImpl(),
  );

  sl.registerLazySingleton<AuthenticationRemoteDataSource>(
    () => AuthenticationRemoteDataSourceImpl(consumer: sl()),
  );

  // Register Data Sources
  sl.registerLazySingleton<SmsRemoteDataSource>(
    () => SmsRemoteDataSourceImpl(consumer: sl<ApiService>()),
  );

  // Register Repositories
  sl.registerLazySingleton<SmsRepo>(
    () => SmsRepoImp(sl<SmsRemoteDataSource>()),
  );

  sl.registerLazySingleton<SaveTokenUseCase>(
    () => SaveTokenUseCase(repository: sl()),
  );

  //SaveApiKeyUseCase
  sl.registerLazySingleton<SaveApiKeyUseCase>(
    () => SaveApiKeyUseCase(repository: sl()),
  );

  //SaveApiSecretUseCase
  sl.registerLazySingleton<SaveApiSecretUseCase>(
    () => SaveApiSecretUseCase(repository: sl()),
  );

  sl.registerLazySingleton<GetTokenUseCase>(
    () => GetTokenUseCase(repository: sl<AuthenticationRepository>()),
  );

  //GetApiKeyUseCase
  sl.registerLazySingleton<GetApiKeyUseCase>(
    () => GetApiKeyUseCase(repository: sl<AuthenticationRepository>()),
  );
  //secret
  sl.registerLazySingleton<GetApiSecretUseCase>(
    () => GetApiSecretUseCase(repository: sl<AuthenticationRepository>()),
  );
  // //GetAppVersionFromDBUseCase

  sl.registerLazySingleton<GetAppVersionFromDBUseCase>(
    () => GetAppVersionFromDBUseCase(apiService: sl()),
  );
  sl.registerLazySingleton<GetIsAgentUseCase>(
    () => GetIsAgentUseCase(repository: sl<AuthenticationRepository>()),
  );
  sl.registerLazySingleton<GetUseNameUseCase>(
    () => GetUseNameUseCase(repository: sl<AuthenticationRepository>()),
  );

  // Register Use Cases
  sl.registerFactory<GetSmsUseCase>(
    () => GetSmsUseCase(repository: sl<SmsRepo>()),
  );
  sl.registerFactory<SendSmsUseCase>(
    () => SendSmsUseCase(repository: sl<SmsRepo>()),
  );

  // sl.registerLazySingleton(() => AppIntercepters());
  sl.registerLazySingleton(
    () => LogInterceptor(
      request: true,
      requestBody: true,
      requestHeader: true,
      responseBody: true,
      responseHeader: true,
      error: true,
    ),
  );

  ///Pagination
  //PaginateChatMsgsController

  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(client: sl()));

  sl.registerLazySingleton<GetComplaintRemoteDataSource>(
    () => GetComplaintRemoteDataSourceImpl(
      consumer: sl(),
    ), // Ensure `consumer` is registered
  );

  sl.registerLazySingleton<
    PaginationController<GetListOfComplaintsUseCase, Complaint>
  >(() => PaginationController(GetListOfComplaintsUseCase()));
}
