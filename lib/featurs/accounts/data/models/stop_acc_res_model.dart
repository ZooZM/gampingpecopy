
import '../../../Bank_accounts_limited_access/data/models/bank_account.dart';


import '../../../create_bank_acc/data/model/create_bank_Acc_res.dart';

class StopAccResModel {
  final String? id;
  final String? name;
  final String? number;
  final String? upiId;
  final bool? global;
  final OpeningBalance? openingBalance;
  final int? bankType;
  final int? accountType;
  final String? merchantId;
  final String? payinSecretKey;
  final String? requestHashKey;
  final String? requestSaltKey;
  final String? aesRequestKey;
  final String? responseHashKey;
  final String? responseSaltKey;
  final String? aesResponseKey;
  final String? aesEncryptionIv;
  final String? aesEncryptionKey;
  final String? kycMobileNumber;
  final String? loginId;
  final String? username;
  final String? password;
  final String? trxnPassword;
  final int? status;
  final String? remark;
  final String? otpAccess;
  final int? channel;
  final String? bankId;
  final String? vendorId;
  final int? dailyLimit;
  final double? limitPercentage;
  final int? dailyIncome;
  final int? incomesToday;
  final bool? isActive;
  final bool? isStatusAutoUpdated;
  final String? qrcodeUrl;
  final String? createdBy;
  final List<String>? beneficiaryAccounts;
  final String? registeredPhoneNo;
  final int? accountNature;
  final String? customerID;
  final String? websiteUrl;
  final List<dynamic>? keyValueList;
  final String? createdAt;
  final String? updatedAt;
  final List<StatusHistory>? statusHistory;
  final int? version;
  final String? closingBalance;
  final List<QrList>? qrsList;
  final bool? showAccNoIFSCCode;
  final bool? showQRUPIId;
  final List<dynamic>? userIds;
  final String? bankAmountRange;
  final List<String>? paymentMethods;

  StopAccResModel({
    this.id,
    this.name,
    this.number,
    this.upiId,
    this.global,
    this.openingBalance,
    this.bankType,
    this.accountType,
    this.merchantId,
    this.payinSecretKey,
    this.requestHashKey,
    this.requestSaltKey,
    this.aesRequestKey,
    this.responseHashKey,
    this.responseSaltKey,
    this.aesResponseKey,
    this.aesEncryptionIv,
    this.aesEncryptionKey,
    this.kycMobileNumber,
    this.loginId,
    this.username,
    this.password,
    this.trxnPassword,
    this.status,
    this.remark,
    this.otpAccess,
    this.channel,
    this.bankId,
    this.vendorId,
    this.dailyLimit,
    this.limitPercentage,
    this.dailyIncome,
    this.incomesToday,
    this.isActive,
    this.isStatusAutoUpdated,
    this.qrcodeUrl,
    this.createdBy,
    this.beneficiaryAccounts,
    this.registeredPhoneNo,
    this.accountNature,
    this.customerID,
    this.websiteUrl,
    this.keyValueList,
    this.createdAt,
    this.updatedAt,
    this.statusHistory,
    this.version,
    this.closingBalance,
    this.qrsList,
    this.showAccNoIFSCCode,
    this.showQRUPIId,
    this.userIds,
    this.bankAmountRange,
    this.paymentMethods,
  });

  factory StopAccResModel.fromJson(Map<String, dynamic> json) {
    return StopAccResModel(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      number: json['number'] as String?,
      upiId: json['upi_id'] as String?,
      global: json['global'] as bool?,
      openingBalance: json['openingBalance'] != null
          ? OpeningBalance.fromJson(json['openingBalance'])
          : null,
      bankType: json['bank_type'] as int?,
      accountType: json['accountType'] as int?,
      merchantId: json['merchant_id'] as String?,
      payinSecretKey: json['payin_secret_key'] as String?,
      requestHashKey: json['request_hash_key'] as String?,
      requestSaltKey: json['request_salt_key'] as String?,
      aesRequestKey: json['aes_request_key'] as String?,
      responseHashKey: json['response_hash_key'] as String?,
      responseSaltKey: json['response_salt_key'] as String?,
      aesResponseKey: json['aes_response_key'] as String?,
      aesEncryptionIv: json['aes_encryption_iv'] as String?,
      aesEncryptionKey: json['aes_encryption_key'] as String?,
      kycMobileNumber: json['kyc_mobile_number'] as String?,
      loginId: json['loginId'] as String?,
      username: json['username'] as String?,
      password: json['password'] as String?,
      trxnPassword: json['trxnPassword'] as String?,
      status: json['status'] as int?,
      remark: json['remark'] as String?,
      otpAccess: json['otpAccess'] as String?,
      channel: json['channel'] as int?,
      bankId: json['bankId'] as String?,
      vendorId: json['vendorId'] as String?,
      dailyLimit: json['daily_limit'] as int?,
      limitPercentage:
      (json['limit_percentage'] as num?)?.toDouble(),
      dailyIncome: json['daily_income'] as int?,
      incomesToday: json['incomes_today'] as int?,
      isActive: json['is_active'] as bool?,
      isStatusAutoUpdated: json['isStatusAutoUpdated'] as bool?,
      qrcodeUrl: json['qrcode_url'] as String?,
      createdBy: json['createdBy'] as String?,
      beneficiaryAccounts: (json['beneficiaryAccounts'] as List?)
          ?.map((e) => e as String)
          .toList(),
      registeredPhoneNo: json['registeredPhoneNo'] as String?,
      accountNature: json['accountNature'] as int?,
      customerID: json['customerID'] as String?,
      websiteUrl: json['websiteUrl'] as String?,
      keyValueList: json['keyValueList'] as List<dynamic>?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      statusHistory: (json['statusHistory'] as List?)
          ?.map((e) => StatusHistory.fromJson(e))
          .toList(),
      version: json['__v'] as int?,
      closingBalance: json['closing_balance'] as String?,
      qrsList: (json['qrsList'] as List?)
          ?.map((e) => QrList.fromJson(e))
          .toList(),
      showAccNoIFSCCode: json['showAccNoIFSCCode'] as bool?,
      showQRUPIId: json['showQRUPIId'] as bool?,
      userIds: json['userIds'] as List<dynamic>?,
      bankAmountRange: json['bankAmountRange'] as String?,
      paymentMethods: (json['paymentMethods'] as List?)
          ?.map((e) => e as String)
          .toList(),
    );
  }
}



class StatusHistory {
  final String prevStatus;
  final String updatedStatus;
  final String date;
  final String updatedChannel;
  final String updatedBy;
  final String dailyIncome;
  final String id;
  final String? remark;
  final String? closingBalance; // Nullable since it's not always present
  final String? freezeAmount;   // Nullable since it's present in JSON but missing in model

  StatusHistory({
    required this.prevStatus,
    required this.updatedStatus,
    required this.date,
    required this.updatedChannel,
    required this.updatedBy,
    required this.dailyIncome,
    required this.id,
    this.remark,
    this.closingBalance, // Nullable
    this.freezeAmount,   // Nullable
  });

  factory StatusHistory.fromJson(Map<String, dynamic> json) => StatusHistory(
    prevStatus: json["prevStatus"] ?? "",
    updatedStatus: json["updatedStatus"] ?? "",
    date: json["date"] ?? "",
    updatedChannel: json["updatedChannel"] ?? "",
    updatedBy: json["updatedBy"] ?? "",
    dailyIncome: json["dailyIncome"] ?? "0",
    id: json["_id"] ?? "",
    remark: json["remark"], // No need for `?? ""` as it's already nullable
    closingBalance: json["closingBalance"] ?? "0", // Provide default if missing
    freezeAmount: json["freezeAmount"]?.toString(), // Convert null to String safely
  );

  Map<String, dynamic> toJson() => {
    "prevStatus": prevStatus,
    "updatedStatus": updatedStatus,
    "date": date,
    "updatedChannel": updatedChannel,
    "updatedBy": updatedBy,
    "dailyIncome": dailyIncome,
    "_id": id,
    if (remark != null) "remark": remark,
    if (closingBalance != null) "closingBalance": closingBalance,
    if (freezeAmount != null) "freezeAmount": freezeAmount,
  };
}
