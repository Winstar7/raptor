import 'package:flutter/material.dart';

import '../models/credit_model.dart';
import '../network/service.dart';


class CreditProvider extends ChangeNotifier {
  final CreditService _service = CreditService();

  CreditModel? creditModel;
  bool isLoading = false;
  String message = "";

  // Fetch credits
  Future<void> fetchCredits(String userId) async {
    isLoading = true;
    notifyListeners();

    try {
      creditModel = await _service.getCredits(userId);
    } catch (e) {
      message = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  // Use credits
  Future<void> useCredits(String userId, int creditsUsed) async {
    isLoading = true;
    notifyListeners();

    message = await _service.useCredits(userId, creditsUsed);

    await fetchCredits(userId); // refresh credits

    isLoading = false;
    notifyListeners();
  }
}