

class GetFindByVendorOrAgentModel {
  String id;
  String name;
  String number;
  String upiId;
  bool? global;
  int accountType;
  String loginId;
  String username;
  String password;
  String trxnPassword;
  int status;
  String otpAccess;
  int channel;
  BankId bankId;
  VendorId vendorId;
  int dailyLimit;
  int limitPercentage;
  int dailyIncome;
  int incomesToday;
  bool? isActive;
  bool? showQRUPIId;
  bool? showAccNoIFSCCode;
  String ifscCode;
  bool? isStatusAutoUpdated;
  String? qrcodeUrl;
  String createdBy;
  String? agentId;
  String? remark;
  List<String> userIds;
  List<dynamic> beneficiaryAccounts;
  List<dynamic> paymentMethods;
  List<Qr> qrsList;
  List<KeyValue> keyValueList;
  DateTime createdAt;
  DateTime updatedAt;
  List<dynamic> statusHistory;
  int v;

  GetFindByVendorOrAgentModel({
    required this.id,
    required this.name,
    required this.number,
    required this.upiId,
    this.global,
    this.remark,
    required this.accountType,
    required this.loginId,
    required this.username,
    required this.password,
    required this.trxnPassword,
    required this.status,
    required this.otpAccess,
    required this.channel,
    required this.bankId,
    required this.vendorId,
    required this.dailyLimit,
    required this.limitPercentage,
    required this.dailyIncome,
    required this.incomesToday,
    required this.isActive,
    this.showQRUPIId,
    this.showAccNoIFSCCode,
    required this.ifscCode,
    this.isStatusAutoUpdated,
    this.qrcodeUrl,
    required this.createdBy,
    this.agentId,
    required this.userIds,
    required this.beneficiaryAccounts,
    required this.paymentMethods,
    required this.qrsList,
    required this.keyValueList,
    required this.createdAt,
    required this.updatedAt,
    required this.statusHistory,
    required this.v,
  });


bool get displayStopButtonBasedOnStatus =>status ==3?true:false;
bool  get displayLiveButtonBasedOnStatus =>(status !=3 &&status !=8)?true:false;

  factory GetFindByVendorOrAgentModel.fromJson(Map<String, dynamic> json) =>
      GetFindByVendorOrAgentModel(
        id: json["id"] ?? "",
        name: json["name"] ?? "",
        number: json["number"] ?? "",
        upiId: json["upi_id"] ?? "",
        global: json["global"],
        accountType: json["accountType"] ?? 0,
        loginId: json["loginId"] ?? "",
        username: json["username"] ?? "",
        password: json["password"] ?? "",
        trxnPassword: json["trxnPassword"] ?? "",
        status: json["status"] ?? 0,
        otpAccess: json["otpAccess"] ?? "",
        channel: json["channel"] ?? 0,
        bankId:
            (json["bankId"] == null || json["bankId"] =='') ?
              BankId(id: "", name: "", v: 0): BankId.fromJson(json["bankId"] ?? {}),
        vendorId: VendorId.fromJson(json["vendorId"] ?? {}),
        dailyLimit: json["daily_limit"] ?? 0,
        limitPercentage: json["limit_percentage"] ?? 0,
        dailyIncome: json["daily_income"] ?? 0,
        incomesToday: json["incomes_today"] ?? 0,
        isActive: json["is_active"],
        showQRUPIId: json["showQRUPIId"],
        remark: json["remark"],
        showAccNoIFSCCode: json["showAccNoIFSCCode"],
        ifscCode: json["ifscCode"] ?? "",
        isStatusAutoUpdated: json["isStatusAutoUpdated"],
        qrcodeUrl: json["qrcode_url"],
        createdBy: json["createdBy"] ?? "",
        agentId: json["agentId"],
        userIds: List<String>.from(json["userIds"]?.map((x) => x) ?? []),
        beneficiaryAccounts: List<dynamic>.from(json["beneficiaryAccounts"] ?? []),
        paymentMethods: List<dynamic>.from(json["paymentMethods"] ?? []),
        qrsList: List<Qr>.from(json["qrsList"]?.map((x) => Qr.fromJson(x)) ?? []),
        keyValueList: List<KeyValue>.from(
            json["keyValueList"]?.map((x) => KeyValue.fromJson(x)) ?? []),
        createdAt: DateTime.parse(json["createdAt"] ?? DateTime.now().toString()),
        updatedAt: DateTime.parse(json["updatedAt"] ?? DateTime.now().toString()),
        statusHistory: List<dynamic>.from(json["statusHistory"] ?? []),
        v: json["__v"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "number": number,
    "upi_id": upiId,
    "global": global,
    "accountType": accountType,
    "loginId": loginId,
    "username": username,
    "password": password,
    "remark": remark,
    "trxnPassword": trxnPassword,
    "status": status,
    "otpAccess": otpAccess,
    "channel": channel,
    "bankId": bankId.toJson(),
    "vendorId": vendorId.toJson(),
    "daily_limit": dailyLimit,
    "limit_percentage": limitPercentage,
    "daily_income": dailyIncome,
    "incomes_today": incomesToday,
    "is_active": isActive,
    "showQRUPIId": showQRUPIId,
    "showAccNoIFSCCode": showAccNoIFSCCode,
    "ifscCode": ifscCode,
    "isStatusAutoUpdated": isStatusAutoUpdated,
    "qrcode_url": qrcodeUrl,
    "createdBy": createdBy,
    "agentId": agentId,
    "userIds": List<dynamic>.from(userIds.map((x) => x)),
    "beneficiaryAccounts": List<dynamic>.from(beneficiaryAccounts),
    "paymentMethods": List<dynamic>.from(paymentMethods),
    "qrsList": List<dynamic>.from(qrsList.map((x) => x.toJson())),
    "keyValueList": List<dynamic>.from(keyValueList.map((x) => x.toJson())),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "statusHistory": List<dynamic>.from(statusHistory),
    "__v": v,
  };
}

class BankId {
  String id;
  String name;
  List<UploadExcelFileHeaderInfo>? uploadExcelFileHeaderInfo;
  dynamic uploadCSVFileHeaderInfo;
  int v;

  BankId({
    required this.id,
    required this.name,
    this.uploadExcelFileHeaderInfo,
    this.uploadCSVFileHeaderInfo,
    required this.v,
  });

  factory BankId.fromJson(Map<String, dynamic> json) => BankId(
    id: json["_id"] ?? "",
    name: json["name"] ?? "",
    uploadExcelFileHeaderInfo: json["uploadExcelFileHeaderInfo"] != null
        ? List<UploadExcelFileHeaderInfo>.from(
        (json["uploadExcelFileHeaderInfo"] as List)
            .map((e) => UploadExcelFileHeaderInfo.fromJson(e)))
        : null,
    uploadCSVFileHeaderInfo: json["uploadCSVFileHeaderInfo"],
    v: json["__v"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "uploadExcelFileHeaderInfo": uploadExcelFileHeaderInfo?.map((e) => e.toJson()).toList(),
    "uploadCSVFileHeaderInfo": uploadCSVFileHeaderInfo,
    "__v": v,
  };
}


class UploadExcelFileHeaderInfo {
  int header;
  List<int> bankAccountIndex;
  DataIndex dataIndex;

  UploadExcelFileHeaderInfo({
    required this.header,
    required this.bankAccountIndex,
    required this.dataIndex,
  });

  factory UploadExcelFileHeaderInfo.fromJson(Map<String, dynamic> json) =>
      UploadExcelFileHeaderInfo(
        header: json["header"],
        bankAccountIndex: List<int>.from(json["bankAccountIndex"].map((x) => x)),
        dataIndex: DataIndex.fromJson(json["dataIndex"]),
      );

  Map<String, dynamic> toJson() => {
    "header": header,
    "bankAccountIndex": List<dynamic>.from(bankAccountIndex.map((x) => x)),
    "dataIndex": dataIndex.toJson(),
  };
}

class DataIndex {
  int date;
  int data;
  int amount;

  DataIndex({
    required this.date,
    required this.data,
    required this.amount,
  });

  factory DataIndex.fromJson(Map<String, dynamic> json) => DataIndex(
    date: json["date"],
    data: json["data"],
    amount: json["amount"],
  );

  Map<String, dynamic> toJson() => {
    "date": date,
    "data": data,
    "amount": amount,
  };
}

class VendorId {
  String id;
  String name;
  String createdBy;
  String relatedTo;
  DateTime createdAt;
  int v;

  VendorId({
    required this.id,
    required this.name,
    required this.createdBy,
    required this.relatedTo,
    required this.createdAt,
    required this.v,
  });

  factory VendorId.fromJson(Map<String, dynamic> json) => VendorId(
    id: json["_id"],
    name: json["name"],
    createdBy: json["createdBy"],
    relatedTo: json["relatedTo"],
    createdAt: DateTime.parse(json["createdAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "createdBy": createdBy,
    "relatedTo": relatedTo,
    "createdAt": createdAt.toIso8601String(),
    "__v": v,
  };
}

class Qr {
  String name;
  String url;
  bool ?isActive;

  Qr({
    required this.name,
    required this.url,
      this.isActive,
  });

  factory Qr.fromJson(Map<String, dynamic> json) => Qr(
    name: json["name"],
    url: json["url"],
    isActive: json["isActive"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "url": url,
    "isActive": isActive,
  };
}

class KeyValue {
  String key;
  String value;

  KeyValue({
    required this.key,
    required this.value,
  });

  factory KeyValue.fromJson(Map<String, dynamic> json) => KeyValue(
    key: json["key"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "value": value,
  };
}
