import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:noviindus/module/home/presentation/screens/home_screen.dart';

import '../../domain/usecases/verify_otp_usecase.dart'; // Import your use case here

class OtpProvider extends ChangeNotifier {
  final VerifyOtpUseCase verifyOtpUseCase;

  bool isLoading = false;
  String errorMessage = '';
  String? selectedCountryCode; // Initially null to indicate not selected
  TextEditingController phoneController = TextEditingController();

  OtpProvider({required this.verifyOtpUseCase});
  bool validateCountryCode(String countryCode) {
    return selectedCountryCode?.isNotEmpty ?? false;
  }

  bool validatePhoneNumber(String phone) {
    return phone.length == 10 && RegExp(r'^[0-9]+$').hasMatch(phone);
  }

  void setSelectedCountryCode(String? value) {
    selectedCountryCode = value;
    notifyListeners();
  }

  Future<void> onContinuePressed(
    String countryCode,
    String phone,
    BuildContext context,
  ) async {
    if (!validateCountryCode(countryCode)) {
      showDialog(
        // barrierColor: Colors.white,
        context: context,
        builder: (_) => AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            'Validation Error',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          content: const Text(
            'Please select a country code.',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    if (!validatePhoneNumber(phone)) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Validation Error'),
          content: const Text('Please enter a valid 10-digit phone number.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      await verifyOtpUseCase.execute(countryCode, phone);
      Fluttertoast.showToast(
        msg: "Login successful",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER, // You can choose TOP, CENTER, BOTTOM
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
      // handle success state or navigation
    } catch (e) {
      errorMessage = e.toString();
      Fluttertoast.showToast(
        msg: "Login failed: ${e.toString()}",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      // handle error state
    }

    isLoading = false;
    notifyListeners();
  }
}
