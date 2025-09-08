class GetAllAgent {
  String? id;
  String? username;
  String? email;
  String? password;
  bool? isActive;
  bool? isCompany;
  bool? isAgent;
  bool? forceLogOut;
  bool? testMode;
  int? hoursUntilBalanceActivation;
  int? payinFeesPercent;
  int? payoutFeesPercent;
  int? settlementFeesPercent;
  List<String>? roles;
  int? userType;
  Vendor? vendorId;
  List<dynamic>? ips;
  String? createdBy;
  DateTime? createdAt;
  int? v;

  GetAllAgent({
    this.id,
    this.username,
    this.email,
    this.password,
    this.isActive,
    this.isCompany,
    this.isAgent,
    this.forceLogOut,
    this.testMode,
    this.hoursUntilBalanceActivation,
    this.payinFeesPercent,
    this.payoutFeesPercent,
    this.settlementFeesPercent,
    this.roles,
    this.userType,
    this.vendorId,
    this.ips,
    this.createdBy,
    this.createdAt,
    this.v,
  });

  factory GetAllAgent.fromJson(Map<String, dynamic> json) => GetAllAgent(
    id: json["_id"],
    username: json["username"],
    email: json["email"],
    password: json["password"],
    isActive: json["isActive"],
    isCompany: json["isCompany"],
    isAgent: json["isAgent"],
    forceLogOut: json["forceLogOut"],
    testMode: json["testMode"],
    hoursUntilBalanceActivation: json["hours_until_balance_activation"],
    payinFeesPercent: json["payin_fees_percent"],
    payoutFeesPercent: json["payout_fees_percent"],
    settlementFeesPercent: json["settlement_fees_percent"],
    roles: List<String>.from(json["roles"].map((x) => x)),
    userType: json["userType"],
    vendorId: json["vendorId"] != null
        ? Vendor.fromJson(json["vendorId"])
        : null,
    ips: List<dynamic>.from(json["ips"].map((x) => x)),
    createdBy: json["createdBy"],
    createdAt: json["createdAt"] != null
        ? DateTime.parse(json["createdAt"])
        : null,
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "username": username,
    "email": email,
    "password": password,
    "isActive": isActive,
    "isCompany": isCompany,
    "isAgent": isAgent,
    "forceLogOut": forceLogOut,
    "testMode": testMode,
    "hours_until_balance_activation": hoursUntilBalanceActivation,
    "payin_fees_percent": payinFeesPercent,
    "payout_fees_percent": payoutFeesPercent,
    "settlement_fees_percent": settlementFeesPercent,
    "roles": roles != null ? List<dynamic>.from(roles!.map((x) => x)) : [],
    "userType": userType,
    "vendorId": vendorId?.toJson(),
    "ips": ips != null ? List<dynamic>.from(ips!.map((x) => x)) : [],
    "createdBy": createdBy,
    "createdAt": createdAt?.toIso8601String(),
    "__v": v,
  };
}

class Vendor {
  String? id;
  String? name;
  String? relatedTo;

  Vendor({
    this.id,
    this.name,
    this.relatedTo,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) => Vendor(
    id: json["_id"],
    name: json["name"],
    relatedTo: json["relatedTo"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "relatedTo": relatedTo,
  };
}
