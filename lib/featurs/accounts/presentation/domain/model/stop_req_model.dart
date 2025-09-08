//
//
//
//
class StopAccountStatusReq {
  final bool isActive;
  final String name;
  final String remark;
  final int status;
  final String freezeAmount;
  final int channel;
  final String bankName;
  final String vendorName;
  final String number;
  final bool isLive;
  final String upiId;

  StopAccountStatusReq({
    required this.isActive,
    required this.name,
    required this.remark,
    required this.status,
    required this.freezeAmount,
    required this.channel,
    required this.bankName,
    required this.vendorName,
    required this.number,
    required this.isLive,
    required this.upiId,
  });

  factory StopAccountStatusReq.fromJson(Map<String, dynamic> json) {
    return StopAccountStatusReq(
      isActive: json['is_active'] ?? false,
      name: json['name'] ?? '',
      remark: json['remark'] ?? '',
      status: json['status'] ?? 0,
      freezeAmount: json['freezeAmount'] ?? '',
      channel: json['channel'] ?? 0,
      bankName: json['bankName'] ?? '',
      vendorName: json['vendorName'] ?? '',
      number: json['number'] ?? '',
      isLive: json['is_live'] ?? false,
      upiId: json['upi_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'is_active': isActive,
      'name': name,
      'remark': remark,
      'status': status,
      'freezeAmount': freezeAmount,
      'channel': channel,
      'bankName': bankName,
      'vendorName': vendorName,
      'number': number,
      'is_live': isLive,
      'upi_id': upiId,
    };
  }
}

