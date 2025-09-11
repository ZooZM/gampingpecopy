class Balances {
  final List<int>? totalCredit;

  Balances({this.totalCredit});

  factory Balances.fromJson(Map<String, dynamic> json) {
    return Balances(
      totalCredit: json['totalCredit'] != null
          ? List<int>.from(json['totalCredit'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'totalCredit': totalCredit};
  }
}
