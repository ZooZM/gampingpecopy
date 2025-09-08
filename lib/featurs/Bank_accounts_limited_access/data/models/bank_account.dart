class BankAccount {
  final String id;
  final String name;
  final String number;
  final String? upiId;
  final bool global;
  final int bankType;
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
  final String bankId;
  final String vendorId;
  final int dailyLimit;
  final int incomesToday;
  final bool isActive;
  final String? qrCodeUrl;
  final String createdBy;
  final String createdAt;
  final String updatedAt;
  final String? closingBalance;
  final String? firstAndLastUtr;
  final String? importDate;
  final int accountType;
  final int channel;
  final int status;
  final int dailyIncome;
  final List<BeneficiaryAccount>? beneficiaryAccounts;
  final bool? isStatusAutoUpdated;
  final double? limitPercentage;
  final String loginId;
  final OpeningBalance? openingBalance;
  final String otpAccess;
  final String password;
  final String? trxnPassword;
  final String username;
  final int accountNature;
  final String? remark;
  final bool? showAccNoIFSCCode;
  final bool? showQRUPIId;
  final int? freezeAmount;

  BankAccount({
    required this.id,
    required this.name,
    required this.number,
    this.upiId,
    required this.global,
    required this.bankType,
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
    required this.bankId,
    required this.vendorId,
    required this.dailyLimit,
    required this.incomesToday,
    required this.isActive,
    this.qrCodeUrl,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.closingBalance,
    this.firstAndLastUtr,
    this.importDate,
    required this.accountType,
    required this.channel,
    required this.status,
    required this.dailyIncome,
    this.beneficiaryAccounts,
    this.isStatusAutoUpdated,
    this.limitPercentage,
    required this.loginId,
    this.openingBalance,
    required this.otpAccess,
    required this.password,
    this.trxnPassword,
    required this.username,
    required this.accountNature,
    this.remark,
    this.showAccNoIFSCCode,
    this.showQRUPIId,
    this.freezeAmount,
  });

   factory BankAccount.fromJson(Map<String, dynamic> json) {
    return BankAccount(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      number: json['number'] ?? '',
      upiId: json['upi_id'],
      global: json['global'] ?? false,
      bankType: json['bank_type'] ?? 0,
      merchantId: json['merchant_id'],
      payinSecretKey: json['payin_secret_key'],
      requestHashKey: json['request_hash_key'],
      requestSaltKey: json['request_salt_key'],
      aesRequestKey: json['aes_request_key'],
      responseHashKey: json['response_hash_key'],
      responseSaltKey: json['response_salt_key'],
      aesResponseKey: json['aes_response_key'],
      aesEncryptionIv: json['aes_encryption_iv'],
      aesEncryptionKey: json['aes_encryption_key'],
      kycMobileNumber: json['kyc_mobile_number'],
      bankId: json['bankId'] ?? '',
      vendorId: json['vendorId'] ?? '',
      dailyLimit: json['daily_limit'] ?? 0,
      incomesToday: json['incomes_today'] ?? 0,
      isActive: json['is_active'] ?? false,
      qrCodeUrl: json['qrcode_url'],
      createdBy: json['createdBy'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      closingBalance: json['closing_balance'],
      firstAndLastUtr: json['firstAndLastUtr'],
      importDate: json['importDate'],
      accountType: json['accountType'] ?? 0,
      channel: json['channel'] ?? 0,
      status: json['status'] ?? 0,
      dailyIncome: json['daily_income'] ?? 0,
      beneficiaryAccounts: (json['beneficiaryAccounts'] as List?)
          ?.map((i) => BeneficiaryAccount.fromJson(i))
          .toList(),
      isStatusAutoUpdated: json['isStatusAutoUpdated'],
      limitPercentage: json['limit_percentage']?.toDouble(),
      loginId: json['loginId'] ?? '',
      openingBalance: json['openingBalance'] != null
          ? OpeningBalance.fromJson(json['openingBalance'])
          : null,
      otpAccess: json['otpAccess'] ?? '',
      password: json['password'] ?? '',
      trxnPassword: json['trxnPassword'],
      username: json['username'] ?? '',
      accountNature: json['accountNature'] ?? 0,
      remark: json['remark'],
      showAccNoIFSCCode: json['showAccNoIFSCCode'],
      showQRUPIId: json['showQRUPIId'],
      freezeAmount: json['freezeAmount'],
    );
  }
}

class BeneficiaryAccount {
  final String id;
  final String name;
  final String number;

  BeneficiaryAccount({
    required this.id,
    required this.name,
    required this.number,
  });

  factory BeneficiaryAccount.fromJson(Map<String, dynamic> json) {
    return BeneficiaryAccount(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      number: json['number'] ?? '',
    );
  }
}

class OpeningBalance {
  final String balance;
  final String date;

  OpeningBalance({
    required this.balance,
    required this.date,
  });

  factory OpeningBalance.fromJson(Map<String, dynamic> json) {
    return OpeningBalance(
      balance: json['balance'] ?? '',
      date: json['date'] ?? '',
    );
  }
  static OpeningBalance defaultValue() {
    return OpeningBalance(balance:' 0.0', date: "");
  }
}
