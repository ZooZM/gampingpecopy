import 'dart:io';

import 'package:flutter_dotenv/flutter_dotenv.dart';


enum ENVIRONMENT {
  DEV,
  QC,
  PROD,
  MOCKUP,
}

var xx;

Future<String> getLocalIpAddress() async {
  for (var interface in await NetworkInterface.list()) {
    for (var address in interface.addresses) {
      if (address.type == InternetAddressType.IPv4 &&
          address.isLoopback == false) {
        xx = address.address;
        return xx;
        // return address.address;
      }
    }
  }
  return xx;
}

func() {
  Future.delayed(const Duration(milliseconds: 600)).then((v) {
    getLocalIpAddress().then((v2) {
      xx = v2;
    });
  });
  return xx;
}

class APiConstants {



  static const BASE_DEV_URL = "https://api.payz365.com/";
  static const BASE_ZEAL_URL = "https://api.zealappayments.com/";
  static const BASE_PAYMENT_CIRCLE_URL = "https://api.paymentcircles.com/";




  static String get getENVUrl {
    switch (environment) {
      case ENVIRONMENT.DEV:
        return BASE_DEV_URL;
      case ENVIRONMENT.QC:
        return BASE_PAYMENT_CIRCLE_URL;
      case ENVIRONMENT.PROD:
        return BASE_ZEAL_URL;
      case ENVIRONMENT.MOCKUP:
        enableMockUp = true;
        return BASE_DEV_URL;
      default:
        return BASE_DEV_URL;
    }
  }

  static var environment = ENVIRONMENT.DEV; // Default environment
  static bool enableMockUp = false;
  static bool isRestrictedEndPoint = true;

  static String get sessionId => dotenv.get("session_id");

  static get STATIC_ACC_ID => dotenv.get("acc_id");

  static String get apiKey => dotenv.get("api_key");

  static const defaultSubStatus = 0;
  static const String getBankAccount = "bank-accounts/limit-exceeded";
  static const String createBankAccount = "bank-accounts/create-from-mobile";
  // static const String createBankAccount = "bank-accounts";
  static const String login = "auth/login";
  static const String banks = "bank";
  static const String createAgent = "auth/register-agent";
  static const String getAllAgents = "vendors/agents";
  static const String fetchPendingTransactions = "transactions/pending-transactions";
  static const String updatePendingTransaction = "transactions/pending";
  static const String findByVendorOrAgent =
      'bank-accounts/find-by-vendor-or-agent';

  ///----
  ///get-agent-messages

  static const String getAgentMessages = "agent-messages/get-messages";

  ////post-agent-messages
  static const String postAgentMessages = "agent-messages/post-messages";

  ///messages

  static const String checkVersion = "mobile-app/get-latest-app-version";

  ///Stop
  static const String bankAccounts = "bank-accounts/";
  static const String getAllVersion = "mobile-app/get-all-versions";
  ///chat

   // static const transaction = "transactions";
   static const transactionDeposit = "transactions/deposit";
   static const transaction = "transactions";
   static const payOutTransaction  = "payout/transactions/withdraw";
   // static const payOutTransaction  = "payout/transactions/create";
   static const updateByOrderIdOrTxnId  = "transactions/update-by-orderid-or-txnid";
   static const checkDepositStatus  = "transactions/status";
   static const checkWithdrawStatus  = "payout/transactions/status";
   static const postChatMessage  = "chat-bot-history";


  static String addComplaint = "complaint";
  static String getComplaints = "complaint/all";

  static String getOneSearch =  'bank-accounts/find-all-by-vendor';


}
