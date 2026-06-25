import 'package:flutter/material.dart';
import '../services/phone_auth_service.dart';
import 'verification_otp_screen.dart';

class ConnexionOtpScreen extends StatefulWidget {
  const ConnexionOtpScreen({super.key});

  @override
  State<ConnexionOtpScreen> createState() => _ConnexionOtpScreenState();
}

class _ConnexionOtpScreenState extends State<ConnexionOtpScreen> {
  final _phoneController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _sendOtp() async {
    setState(() => _isLoading = true);
    try {
      final phoneService = PhoneAuthService();
      final phoneNumber = _phoneController.text.trim();
      
      if (phoneNumber.isEmpty) {
        setState(() => _errorMessage = 'Veuillez entrer un numéro de téléphone');
        return;
      }

      await phoneService.signInWithPhoneNumber(
        phoneNumber,
        (verificationId) {
          if (mounted) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => VerificationOtpScreen(verificationId: verificationId),
              ),
            );
          }
        },
      );
    } catch (e) {
      setState(() => _errorMessage = e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              const Text(
                'Connexion',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF2e1503)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'Bienvenue chez Bafoussam Eats',
                style: TextStyle(fontSize: 15, color: Color(0xFF8c7166)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              const Text(
                'Numéro de téléphone',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 2),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: '+237 XXXXXXXXX',
                  hintStyle: const TextStyle(color: Color(0xFF584238)),
                  filled: true,
                  fillColor: const Color(0xFFFFF1EA),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFE0C0B2)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFE0C0B2)),
                  ),
                ),
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  _errorMessage!,
                  style: const TextStyle(color: Color(0xFFba1a1a), fontSize: 13),
                ),
              ],
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _isLoading ? null : _sendOtp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9e3e00),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : const Text(
                        'Envoyer le code',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Vous recevrez un code OTP par SMS',
                style: TextStyle(fontSize: 13, color: Color(0xFF8c7166)),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
