// ignore_for_file: must_be_immutable

import 'dart:convert';
import 'dart:developer';

import 'package:equatable/equatable.dart';

class UserLoginModel extends Equatable {
  final String? id;
  final String? username;
  final String? email;
  final bool? isCompany;
  final bool? isAgent;
  final bool? forceLogOut;
  final List<String>? roles;
  final int? userType;
  final String? vendorId;
  final String? createdBy;
  final DateTime? createdAt;
  final String? callbackUrl;
  final String? redirectUrl;
  final double? openingBalance;
  final String? apiKey;
  final String? apiSecret;
  final String? token;

  // Private field to cache role-based checks
  bool? _isAllowedToSeeAgentSms;

  UserLoginModel({
    this.id,
    this.username,
    this.email,
    this.isCompany,
    this.isAgent,
    this.forceLogOut,
    this.roles,
    this.userType,
    this.vendorId,
    this.createdBy,
    this.createdAt,
    this.callbackUrl,
    this.redirectUrl,
    this.openingBalance,
    this.apiKey,
    this.apiSecret,
    this.token,
  });

  factory UserLoginModel.fromJson(Map<String, dynamic> json) {
    return UserLoginModel(
      id: json['user']?['_id'] as String?,
      username: json['user']?['username'] as String?,
      email: json['user']?['email'] as String?,
      isCompany: json['user']?['isCompany'] as bool?,
      isAgent: json['user']?['isAgent'] as bool?,
      forceLogOut: json['user']?['forceLogOut'] as bool?,
      roles: json['user']?['roles'] != null
          ? List<String>.from(json['user']['roles'] as List<dynamic>)
          : null,
      userType: json['user']?['userType'] as int?,
      vendorId: json['user']?['vendorId'] as String?,
      createdBy: json['user']?['createdBy'] as String?,
      createdAt: json['user']?['createdAt'] != null
          ? DateTime.parse(json['user']['createdAt'])
          : null,
      callbackUrl: json['user']?['callbackUrl'] as String?,
      redirectUrl: json['user']?['redirectUrl'] as String?,
      openingBalance: json['user']?['openingBalance'] != null
          ? (json['user']['openingBalance'] as num).toDouble()
          : null,
      apiKey: json['user']?['apiKey'] as String?,
      apiSecret: json['user']?['apiSecret'] as String?,
      token: json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': {
        '_id': id,
        'username': username,
        'email': email,
        'isCompany': isCompany,
        'isAgent': isAgent,
        'forceLogOut': forceLogOut,
        'roles': roles,
        'userType': userType,
        'vendorId': vendorId,
        'createdBy': createdBy,
        'createdAt': createdAt?.toIso8601String(),
        'callbackUrl': callbackUrl,
        'redirectUrl': redirectUrl,
        'openingBalance': openingBalance,
        'apiKey': apiKey,
        'apiSecret': apiSecret,
      },
      'token': token,
    };
  }

  // Checks if the user has the 'Show Agent Messages' role
  bool get isAllowedToSeeAgentSms {
    if (_isAllowedToSeeAgentSms != null) {
      return _isAllowedToSeeAgentSms!;
    }
    final normalizedRoles =
        roles?.map((role) => role.trim().toLowerCase()).toList() ?? [];
    _isAllowedToSeeAgentSms = normalizedRoles.contains('show agent messages');

    log('Roles normalized: $normalizedRoles');
    log('isAllowedToSeeAgentSms accessed: $_isAllowedToSeeAgentSms');
    return _isAllowedToSeeAgentSms!;
  }

  bool get isAdmin {
    final normalizedRoles =
        roles?.map((role) => role.trim().toLowerCase()).toList() ?? [];
    return normalizedRoles.contains('admin');
  }

  String toMap() => json.encode(toJson());

  factory UserLoginModel.fromMap(String jsn) =>
      UserLoginModel.fromJson(json.decode(jsn));

  @override
  List<Object?> get props => [
    id,
    username,
    email,
    isCompany,
    isAgent,
    forceLogOut,
    roles,
    userType,
    vendorId,
    createdBy,
    createdAt,
    callbackUrl,
    redirectUrl,
    openingBalance,
    apiKey,
    apiSecret,
    token,
  ];
}
