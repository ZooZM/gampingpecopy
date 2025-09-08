enum MessageType { buttons, qrCode, upi, imps, unknown ,

  utrNumberSubmission,
  failedUtr,
  utrNotChanged,
  wrongUtr,
  wrongAmount,
  depositCheckStatus,
  withdrawalCheckStatus,
  googlePay,
  paytm,
  phonePe,
  bhimUpi,


  numericalAction



}


MessageType getMessageType(Map<String, dynamic>? metadata) {
  print('messageType ::1 $metadata');
  if (metadata == null) return MessageType.unknown;

  if (metadata.containsKey('buttons')) {
    return MessageType.buttons;
  }
    if (metadata.containsKey('qrCodeUrl')) {
    return MessageType.qrCode;
  }
    if (metadata.containsKey('upi')) {
    return MessageType.upi;
  }
    if (metadata.containsKey('imps')) {
    return MessageType.imps;
  }
    if (metadata.containsKey('utrNumberSubmission')) {
    return MessageType.utrNumberSubmission;
  }
    if (metadata.containsKey('failedUtr')) {
    return MessageType.failedUtr;
  }
    if (metadata.containsKey('utrNotChanged')) {
    return MessageType.utrNotChanged;
    }
    if(metadata.containsKey('wrongUtr')) {
      return MessageType.wrongUtr;
    }
    if(metadata.containsKey('depositCheckStatus')) {
      return MessageType.depositCheckStatus;
    }
    if (metadata.containsKey('withdrawalCheckStatus')) {
      return MessageType.withdrawalCheckStatus;
    }
    if (metadata.containsKey('wrongAmount')) {
      return MessageType.wrongAmount;
    }
    if (metadata.containsKey('googlePay')) {
      return MessageType.googlePay;
    }
    if (metadata.containsKey('paytm')) {
      return MessageType.paytm;
    }
    if (metadata.containsKey('phonePe')) {
      return MessageType.phonePe;
    }
    if (metadata.containsKey('bhimUpi')) {
      return MessageType.bhimUpi;
    }
  print('messageType ::3 $metadata');
  return MessageType.unknown;
}
