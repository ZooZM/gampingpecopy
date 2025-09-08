
class CreateAccRes {
  final int? status;
  final String? message;
  final Data? data;

  CreateAccRes({this.status, this.message, this.data});

  factory CreateAccRes.fromJson(Map<String, dynamic> json) {
    return CreateAccRes(
      status: json['status'] as int?,
      message: json['message'] as String?,
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class Data {
  final String? name;
  final String? number;
  final String? upiId;
  final bool? global;
  final int? accountType;
  final String? loginId;
  final String? username;
  final String? password;
  final String? trxnPassword;
  final int? status;
  final String? otpAccess;
  final int? channel;
  final String? bankId;
  final String? vendorId;
  final double? dailyLimit;
  final double? limitPercentage;
  final double? dailyIncome;
  final double? incomesToday;
  final bool? isActive;
  final bool? showQRUPIId;
  final bool? showAccNoIFSCCode;
  final String? ifscCode;
  final bool? isStatusAutoUpdated;
  final String? qrcodeUrl;
  final String? createdBy;
  final List<String>? userIds;
  final List<dynamic>? beneficiaryAccounts;
  final String? registeredPhoneNo;
  final List<dynamic>? paymentMethods;
  final List<QrList>? qrsList;
  final List<KeyValueList>? keyValueList;
  final String? id;
  final String? createdAt;
  final String? updatedAt;
  final List<dynamic>? statusHistory;
  final int? v;

  Data({
    this.name,
    this.number,
    this.upiId,
    this.global,
    this.accountType,
    this.loginId,
    this.username,
    this.password,
    this.trxnPassword,
    this.status,
    this.otpAccess,
    this.channel,
    this.bankId,
    this.vendorId,
    this.dailyLimit,
    this.limitPercentage,
    this.dailyIncome,
    this.incomesToday,
    this.isActive,
    this.showQRUPIId,
    this.showAccNoIFSCCode,
    this.ifscCode,
    this.isStatusAutoUpdated,
    this.qrcodeUrl,
    this.createdBy,
    this.userIds,
    this.beneficiaryAccounts,
    this.registeredPhoneNo,
    this.paymentMethods,
    this.qrsList,
    this.keyValueList,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.statusHistory,
    this.v,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      name: json['name'] as String?,
      number: json['number'] as String?,
      upiId: json['upi_id'] as String?,
      global: json['global'] as bool?,
      accountType: json['accountType'] as int?,
      loginId: json['loginId'] as String?,
      username: json['username'] as String?,
      password: json['password'] as String?,
      trxnPassword: json['trxnPassword'] as String?,
      status: json['status'] as int?,
      otpAccess: json['otpAccess'] as String?,
      channel: json['channel'] as int?,
      bankId: json['bankId'] as String?,
      vendorId: json['vendorId'] as String?,
      dailyLimit: (json['daily_limit'] as num?)?.toDouble(),
      limitPercentage: (json['limit_percentage'] as num?)?.toDouble(),
      dailyIncome: (json['daily_income'] as num?)?.toDouble(),
      incomesToday: (json['incomes_today'] as num?)?.toDouble(),
      isActive: json['is_active'] as bool?,
      showQRUPIId: json['showQRUPIId'] as bool?,
      showAccNoIFSCCode: json['showAccNoIFSCCode'] as bool?,
      ifscCode: json['ifscCode'] as String?,
      isStatusAutoUpdated: json['isStatusAutoUpdated'] as bool?,
      qrcodeUrl: json['qrcode_url'] as String?,
      createdBy: json['createdBy'] as String?,
      userIds: (json['userIds'] as List<dynamic>?)?.map((e) => e as String).toList(),
      beneficiaryAccounts: json['beneficiaryAccounts'] as List<dynamic>?,
      registeredPhoneNo: json['registeredPhoneNo'] as String?,
      paymentMethods: json['paymentMethods'] as List<dynamic>?,
      qrsList: (json['qrsList'] as List<dynamic>?)
          ?.map((e) => QrList.fromJson(e as Map<String, dynamic>))
          .toList(),
      keyValueList: (json['keyValueList'] as List<dynamic>?)
          ?.map((e) => KeyValueList.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['_id'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      statusHistory: json['statusHistory'] as List<dynamic>?,
      v: json['__v'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'number': number,
      'upi_id': upiId,
      'global': global,
      'accountType': accountType,
      'loginId': loginId,
      'username': username,
      'password': password,
      'trxnPassword': trxnPassword,
      'status': status,
      'otpAccess': otpAccess,
      'channel': channel,
      'bankId': bankId,
      'vendorId': vendorId,
      'daily_limit': dailyLimit,
      'limit_percentage': limitPercentage,
      'daily_income': dailyIncome,
      'incomes_today': incomesToday,
      'is_active': isActive,
      'showQRUPIId': showQRUPIId,
      'showAccNoIFSCCode': showAccNoIFSCCode,
      'ifscCode': ifscCode,
      'isStatusAutoUpdated': isStatusAutoUpdated,
      'qrcode_url': qrcodeUrl,
      'createdBy': createdBy,
      'userIds': userIds,
      'beneficiaryAccounts': beneficiaryAccounts,
      'registeredPhoneNo': registeredPhoneNo,
      'paymentMethods': paymentMethods,
      'qrsList': qrsList?.map((e) => e.toJson()).toList(),
      'keyValueList': keyValueList?.map((e) => e.toJson()).toList(),
      '_id': id,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'statusHistory': statusHistory,
      '__v': v,
    };
  }
}

class QrList {
  final String? name;
  final String? url;

  QrList({this.name, this.url});

  factory QrList.fromJson(Map<String, dynamic> json) {
    return QrList(
      name: json['name'] as String?,
      url: json['url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'url': url,
    };
  }
}

class KeyValueList {
  final String? key;
  final String? value;
  final String? createdBy;
  final String? createdDate;
  final bool? isDeleted;
  final String? id;

  KeyValueList({
    this.key,
    this.value,
    this.createdBy,
    this.createdDate,
    this.isDeleted,
    this.id,
  });

  factory KeyValueList.fromJson(Map<String, dynamic> json) {
    return KeyValueList(
      key: json['key'] as String?,
      value: json['value'] as String?,
      createdBy: json['createdBy'] as String?,
      createdDate: json['createdDate'] as String?,
      isDeleted: json['isDeleted'] as bool?,
      id: json['_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'value': value,
      'createdBy': createdBy,
      'createdDate': createdDate,
      'isDeleted': isDeleted,
      '_id': id,
    };
  }
}
