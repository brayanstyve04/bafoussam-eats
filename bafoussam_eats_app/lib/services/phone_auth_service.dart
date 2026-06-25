class PhoneAuthService {
  Future<void> signInWithPhoneNumber(
    String phoneNumber,
    void Function(String verificationId) onCodeSent,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    onCodeSent('local-preview-verification');
  }

  Future<void> verifyOTP(String verificationId, String smsCode) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (smsCode.length != 6) {
      throw ArgumentError('Code OTP invalide');
    }
  }

  Future<void> signOut() async {}
}
