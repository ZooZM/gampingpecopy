import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gamingpe/featurs/auth/domain/use_cases/get_auth_data.dart';
import 'package:gamingpe/helper/sms/sms_services.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/use_cases/cache_user_model.dart';
import '../../domain/use_cases/login_use_case.dart';
import '../../domain/use_cases/save_auth_header_data.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;
  final SaveTokenUseCase saveTokenUseCase;
  final SaveApiSecretUseCase saveApiSecretUseCase;
  final SaveApiKeyUseCase saveApiKeyUseCase;
  final GetTokenUseCase getTokenUseCase;
  final SendSmsService sendSmsService;
  final CacheUserModelUseCase cacheUserModelUseCase;
  final GetCachedUserDataUseCase getCachedUserDataUseCase;

  LoginCubit(
    this.loginUseCase,
    this.saveTokenUseCase,
    this.getTokenUseCase,
    this.sendSmsService,
    this.cacheUserModelUseCase,
    this.getCachedUserDataUseCase,
    this.saveApiSecretUseCase,
    this.saveApiKeyUseCase,
  ) : super(LoginInitial());

  TextEditingController phoneController = TextEditingController();
  TextEditingController passcodeController = TextEditingController();
  FocusNode phoneNode = FocusNode();
  FocusNode passcodeNode = FocusNode();
  final formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(LoginPasswordVisibilityToggled());
  }

  void init() {
    phoneController.addListener(idValidButton);
    passcodeController.addListener(idValidButton);
  }

  @override
  Future<void> close() {
    phoneController.removeListener(idValidButton);
    passcodeController.removeListener(idValidButton);
    phoneController.dispose();
    passcodeController.dispose();
    return super.close();
  }

  saveIaAgent({required bool isAgent}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isAgent', isAgent);
  }

  saveIsAdmin({required bool isAdmin}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isAdmin', isAdmin);
  }

  saveUserName({required String userName}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', userName);
  }

  Future<void> loginUser({required BuildContext context}) async {
    emit(LoginLoading());

    final result = await loginUseCase(
      mobile: phoneController.text,
      passcode: passcodeController.text,
    );

    result.whenOrNull(
      success: (data) async {
        try {
          log('Login success: $data');

          final isInvalid =
              data.token == null ||
              data.isAgent == null ||
              data.email == null ||
              data.username == null;

          if (isInvalid) {
            _showSnackBar(context, 'Invalid credentials. Please try again.');
            passcodeController.clear();
            emit(LoginError(errorMessage: 'Invalid login data'));
            return;
          }

          // Save token & related info
          await saveTokenUseCase(token: data.token ?? '');
          await saveApiKeyUseCase(apiKey: data.apiKey ?? '');
          await saveApiSecretUseCase(apiSecret: data.apiSecret ?? '');
          await saveIaAgent(isAgent: data.isAgent ?? false);
          await saveUserName(userName: data.username ?? '');

          await cacheUserModelUseCase.call(user: data).then((_) async {
            final cachedUser = await getCachedUserDataUseCase();
            log("::User Local Data $cachedUser");
          });

          checkUserRolesAndCache(data);

          final token = await getTokenUseCase();
          log('Retrieved token: $token');
          if (token == null) {
            log('Token is null, skipping SMS send');
          }

          _resetInputs();
          emit(LoginSuccess(user: data));
        } catch (e, st) {
          log('Unexpected error during login: $e', stackTrace: st);
          emit(LoginError(errorMessage: 'Unexpected login error'));
          _showSnackBar(context, 'Something went wrong. Please try again.');
        }
      },
      error: (message, errorList) {
        final errorMsg =
            message?.split('Msg is: ').last ?? message ?? 'Unknown error';
        log('Login error: $errorMsg');

        emit(LoginError(errorMessage: errorMsg));
        _showSnackBar(context, 'Error login: $errorMsg', isError: true);
        passcodeController.clear();
      },
    );
  }

  void checkUserRolesAndCache(data) async {
    bool hasShowAgentMessagesRole = data.roles!.any(
      (c) => c == 'Show Agent Messages',
    );
    bool hasAdminRole = data.roles!.any((c) => c == 'Admin');

    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setBool('hasShowAgentMessagesRole', hasShowAgentMessagesRole);
    await saveIsAdmin(isAdmin: hasAdminRole);

    if (hasShowAgentMessagesRole) {
      print('The user has the "Show Agent Messages" role.');
    } else if (hasAdminRole) {
      print('The user has the "Admin" role.');
    } else {
      print('The user does not have the "Show Agent Messages" role.');
    }
  }

  final isValid = ValueNotifier<bool>(false);
  final isLoading = ValueNotifier<bool>(false);

  idValidButton() {
    bool newIsValid =
        phoneController.text.isNotEmpty && passcodeController.text.isNotEmpty;

    emit(FormValidState(isValid: newIsValid));
    return isValid.value;
  }

  validateForm(context) {
    if (formKey.currentState!.validate()) {
      isValid.value = true;
      loginUser(context: context);
    } else {
      isValid.value = false;
      emit(LoginError(errorMessage: 'Error login '));
    }
  }

  void _resetInputs() {
    phoneController.clear();
    passcodeController.clear();
    phoneNode.unfocus();
    passcodeNode.unfocus();
  }

  void _showSnackBar(
    BuildContext context,
    String message, {
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.black)),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }
}
