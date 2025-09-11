import 'dart:convert';

import 'package:gamingpe/featurs/Bank_accounts_limited_access/data/models/bank_account.dart';
import 'package:gamingpe/featurs/accounts/data/models/find_by_vendor_model.dart';
import 'package:gamingpe/featurs/accounts/data/models/stop_acc_res_model.dart';
import 'package:gamingpe/featurs/accounts/presentation/domain/entities/stop_req_model.dart';
import 'package:gamingpe/featurs/auth/domain/entities/user_entity.dart';
import 'package:gamingpe/featurs/complaint/data/model/add_complain_req.dart';
import 'package:gamingpe/featurs/complaint/data/model/complaint_bank_acc_model.dart';
import 'package:gamingpe/featurs/create_bank_acc/data/model/bank_name_model.dart';
import 'package:gamingpe/featurs/create_bank_acc/data/model/craete_bank_acc_req.dart';
import 'package:gamingpe/featurs/create_bank_acc/data/model/create_bank_Acc_res.dart';
import 'package:gamingpe/featurs/create_bank_acc/data/model/get_all_agents_model.dart';
import 'package:gamingpe/featurs/onboarding/model/app_version_res.dart';
import 'package:gamingpe/featurs/profile/data/model/create_agent_res.dart';
import 'package:gamingpe/featurs/sms_screen/data/model/sms_res_model.dart';
// import '../featurs/Bank_accounts_limited_access/data/models/bank_account.dart';
// import '../featurs/accounts/data/models/find_by_vendor_model.dart';
// import '../featurs/accounts/data/models/stop_acc_res_model.dart';
// import '../featurs/accounts/presentaion/domain/model/stop_req_model.dart';
// import '../featurs/auth/domain/entities/user_entity.dart';
// import '../featurs/complaint/data/model/add_complain_req.dart';
// import '../featurs/complaint/data/model/complaint_bank_acc_model.dart';
// import '../featurs/create_bank_acc/data/model/bank_name_model.dart';
// import '../featurs/create_bank_acc/data/model/craete_bank_acc_req.dart';
// import '../featurs/create_bank_acc/data/model/create_bank_Acc_res.dart';
// import '../featurs/create_bank_acc/data/model/get_all_agents_model.dart';
// import '../featurs/onboarding/model/app_version_res.dart';
// import '../featurs/profile/data/model/create_agent_res.dart';
// import '../featurs/sms_screen/data/model/sms_res_model.dart';
import 'api_constants.dart';
import 'network_service.dart';
import 'network_state.dart';

class ApiService {
  final NetworkService _networkService;

  ApiService(this._networkService);

  Future<NetworkState<List<BankAccount>>> getBankAccounts() async {
    return await _networkService.invokeRequest(
      method: HttpMethods.get,
      converter: (json) {
        final List<dynamic> jsonList = json as List<dynamic>;
        return jsonList.map((item) => BankAccount.fromJson(item)).toList();
      },
      endpoint: APiConstants.getBankAccount,
      isMockupRequest: false,
    );
  }

  Future<NetworkState<List<BankNameModel>>> getBank() async {
    return await _networkService.invokeRequest(
      method: HttpMethods.get,
      converter: (json) {
        print(' The data is a List  ${json is List}');
        print(' The data is a Map  ${json is Map}');
        // Handle raw List directly
        if (json is List) {
          return json.map((item) => BankNameModel.fromJson(item)).toList();
        }
        // Handle wrapped response like { data: [...] }
        else if (json is Map<String, dynamic> && json["data"] is List) {
          return (json["data"] as List)
              .map((item) => BankNameModel.fromJson(item))
              .toList();
        } else {
          throw Exception("Invalid response format: ${json.runtimeType}");
        }
      },
      endpoint: APiConstants.banks,
      isMockupRequest: false,
    );
  }

  Future<NetworkState<List<GetAllAgent>>> getAllAgents() async {
    return await _networkService.invokeRequest(
      method: HttpMethods.get,
      converter: (json) {
        final List<dynamic> jsonList = json as List<dynamic>;
        return jsonList.map((item) => GetAllAgent.fromJson(item)).toList();
      },
      endpoint: APiConstants.getAllAgents,
      isMockupRequest: false,
    );
  }

  Future<NetworkState<List<GetFindByVendorOrAgentModel>>>
  findByVendorOrAgent() async {
    return await _networkService.invokeRequest(
      method: HttpMethods.post,
      endpoint: APiConstants.findByVendorOrAgent,
      data: {},
      isFormData: false,
      isMockupRequest: false,
      converter: (json) {
        try {
          if (json is List) {
            return json
                .map((item) => GetFindByVendorOrAgentModel.fromJson(item))
                .toList();
          }
          if (json is Map<String, dynamic> && json["data"] is List) {
            return (json["data"] as List)
                .map((item) => GetFindByVendorOrAgentModel.fromJson(item))
                .toList();
          }

          throw Exception("❌ Unexpected response format: ${json.runtimeType}");
        } catch (e, stacktrace) {
          print("⚠️ Error during parsing: $e");
          print("🧾 Stacktrace: $stacktrace");
          rethrow;
        }
      },
    );
  }

  Future<NetworkState<UserLoginModel>> login({
    required String name,
    required String password,
  }) async {
    return await _networkService.invokeRequest(
      method: HttpMethods.post,
      converter: (json) => UserLoginModel.fromJson(json),
      endpoint: APiConstants.login,
      data: {'email': name, 'password': password},
      isFormData: false,
      isMockupRequest: false,
    );
  }

  Future<NetworkState<CreateAccRes>> createBankAccount(
    CreateBankAccountReq createBankAccountReq,
  ) async {
    return await _networkService.invokeRequest(
      method: HttpMethods.post,
      converter: (json) => CreateAccRes.fromJson(json),
      endpoint: APiConstants.createBankAccount,
      isFormData: false,
      data: createBankAccountReq.toJson(),
      isMockupRequest: false,
    );
  }

  Future<NetworkState<CreateAgentRes>> createAgent({
    required userName,
    required email,
    required password,
  }) async {
    return await _networkService.invokeRequest(
      method: HttpMethods.post,
      converter: (json) => CreateAgentRes.fromJson(json),
      endpoint: APiConstants.createAgent,
      isFormData: false,
      data: {'username': userName, 'email': email, 'password': password},
      isMockupRequest: false,
    );
  }

  // ///____________________

  Future<NetworkState<List<SmsResponseModel>>> getSms() async {
    //movies
    return await _networkService.invokeRequest(
      method: HttpMethods.get,
      converter: (json) {
        final List<dynamic> jsonList = json as List<dynamic>;
        return jsonList.map((item) => SmsResponseModel.fromJson(item)).toList();
      },
      endpoint: APiConstants.getAgentMessages,
      isMockupRequest: false,
    );
  }

  ///Post sms\'s  for on db

  Future<NetworkState<dynamic>> postAgentMessages({
    required List<Map<String, dynamic>> messages,
  }) async {
    List<Map<String, dynamic>> formattedMessages = messages.map((message) {
      return {
        "messageId": message['messageId'] ?? '',
        "messageContent": message['messageContent'] ?? '',
        "receivedDate": message['receivedDate'] ?? '',
        "phoneNumber": message['phoneNumber'] ?? '',
        "deviceModel": message['deviceModel'] ?? '',
        "androidId": message['androidId'] ?? '',
        "manufacturer": message['manufacturer'] ?? '',
        "androidVersion": message['androidVersion'] ?? '',
        "appVersion": message['appVersion'] ?? '',
      };
    }).toList();

    return await _networkService.invokeRequest(
      method: HttpMethods.post,
      converter: (json) {
        return json;
      },
      isFormData: false,
      data: formattedMessages,
      endpoint: APiConstants.postAgentMessages,
      isMockupRequest: false,
      sendAsRawJson: true,
    );
  }

  ///Post sms\'s  for multi db

  Future<NetworkState<dynamic>> postAgentMessagesForMultipleDbs({
    required List<Map<String, dynamic>> messages,
    List<ENVIRONMENT> environments = const [
      ENVIRONMENT.DEV,
      ENVIRONMENT.QC,
      ENVIRONMENT.PROD,
    ],
  }) async {
    List<Map<String, dynamic>> formattedMessages = messages.map((message) {
      return {
        "messageId": message['messageId'] ?? '',
        "messageContent": message['messageContent'] ?? '',
        "receivedDate": message['receivedDate'] ?? '',
        "phoneNumber": message['phoneNumber'] ?? '',
        "deviceModel": message['deviceModel'] ?? '',
        "androidId": message['androidId'] ?? '',
        "manufacturer": message['manufacturer'] ?? '',
        "androidVersion": message['androidVersion'] ?? '',
        "appVersion": message['appVersion'] ?? '',
      };
    }).toList();

    List<NetworkState<dynamic>> results = [];

    for (var environment in environments) {
      try {
        final result = await _networkService.invokeRequest(
          method: HttpMethods.post,
          converter: (json) {
            return json;
          },
          endpoint: APiConstants.postAgentMessages,
          isFormData: false,
          sendAsRawJson: true,
          data: formattedMessages,
          isRestrictedEndPoint: false,
          overrideEnvironment: environment,
        );

        // Handle the result using `when`
        results.add(
          result.when(
            success: (data) {
              return NetworkState.success(data: data);
            },
            error: (message, errorList) {
              return NetworkState.error(message: message, errorList: errorList);
            },
            initial: () {
              return const NetworkState.error(
                message: "Unexpected initial state encountered",
              );
            },
          ),
        );
      } catch (e) {
        print("Error in stopOnAllEnvironments for $environment: $e");
      }
    }

    // Check if any result was successful, otherwise return the first error encountered
    for (var result in results) {
      // if (result is NetworkStateSuccess) {
      return result; // Return the first successful result
      // }
    }

    // If no success, return an error
    return const NetworkState.error(message: "Failed in all environments.");
  }

  ///Stop
  Future<NetworkState<StopAccResModel>> stopOnAllEnvironments({
    required StopAccountStatusReq stopAccountStatusReq,
    required String id,
    List<ENVIRONMENT> environments = const [
      ENVIRONMENT.DEV,
      ENVIRONMENT.QC,
      ENVIRONMENT.PROD,
    ],
  }) async {
    if (id.isEmpty) {
      return const NetworkState.error(message: "ID cannot be empty");
    }

    for (var environment in environments) {
      try {
        final result = await _networkService.invokeRequest(
          method: HttpMethods.put,
          converter: (json) {
            // return json;
            print('🔹 Raw Response: $json');

            // ✅ تأكد إن `json` مش `String`
            if (json is String) {
              try {
                json = jsonDecode(json); // تحويل النص إلى JSON
              } catch (e) {
                throw Exception("❌ Invalid JSON response: $json");
              }
            }

            if (json is! Map<String, dynamic>) {
              throw Exception("❌ Response is not a valid JSON object: $json");
            }

            return StopAccResModel.fromJson(json);
          },
          endpoint: APiConstants.bankAccounts + id,
          isFormData: false,
          isXWwwForm: true,
          data: stopAccountStatusReq.toJson(),
          overrideEnvironment: environment,
        );

        print('✅ JSON Response: $result');

        return result.when(
          success: (data) {
            print("✅ Success for $environment: $data");

            return NetworkState.success(data: data);
          },
          error: (message, errorList) {
            print("❌ Error for $environment: $message");
            return NetworkState.error(message: message, errorList: errorList);
          },
          initial: () {
            return const NetworkState.error(
              message: "Unexpected initial state encountered",
            );
          },
        );
      } catch (e) {
        print("❌ Exception in stopOnAllEnvironments for $environment: $e");
      }
    }

    return const NetworkState.error(message: "Failed in all environments.");
  }

  // ///update bank details
  Future<NetworkState<StopAccResModel>> updateBankAcc(
    CreateBankAccountReq createBankAccountReq,
  ) async {
    // Future<NetworkState< GetFindByVendorOrAgentModel>> updateBankAcc( CreateBankAccountReq createBankAccountReq) async {
    return await _networkService.invokeRequest(
      method: HttpMethods.put,
      // converter: (json) => GetFindByVendorOrAgentModel.fromJson(json),
      converter: (json) {
        print("JSON Type: ${json.runtimeType}");
        print("JSON Data: $json");
        return StopAccResModel.fromJson(json);
        // return GetFindByVendorOrAgentModel.fromJson(json);
      },
      endpoint: APiConstants.bankAccounts + createBankAccountReq.bankId! ?? '',
      isFormData: false,
      data: {"qrsList": List<dynamic>.from(createBankAccountReq.qrList ?? [])},
      isMockupRequest: false,
    );
  }

  // ///checkVersion
  Future<NetworkState<AddVersionResponse>> checkVersion() async {
    return await _networkService.invokeRequest(
      method: HttpMethods.get,
      converter: (json) => AddVersionResponse.fromJson(json),
      endpoint: APiConstants.checkVersion,
      isFormData: true,
      isMockupRequest: false,
    );
  }

  // ///Chat bot

  // ///addComplaint
  Future<NetworkState<dynamic>> addComplaint({
    required ComplaintRequest req,
  }) async {
    return await _networkService.invokeRequest(
      method: HttpMethods.post,
      converter: (json) => json,
      endpoint: APiConstants.addComplaint,
      data: req.toJson(),
      isMockupRequest: false,
    );
  }

  Future<NetworkState<List<ComplaintBankAccount>>> getOneSearch(
    String search,
  ) async {
    return await _networkService.invokeRequest(
      method: HttpMethods.post,
      converter: (json) => ComplaintBankAccount.fromJsonList(json),
      endpoint: APiConstants.getOneSearch,
      // queryParams:{"query": search},
      data: {
        "filter": {
          "name": search,
          // "name":"RK"
        },
      },
      isMockupRequest: false,
    );
  }
}
