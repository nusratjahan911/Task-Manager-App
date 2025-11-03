import 'package:flutter/material.dart';

import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';

class VerifyOtpProvider extends ChangeNotifier{
  bool _verifyOtpInProgress = false;
  String? _errorMessage;
  String? _email;

  bool get verifyOtpInProgress => _verifyOtpInProgress;
  String? get errorMessage => _errorMessage;

  String? get email => _email;

  Future<bool> verifyOTP(String otp, String email) async{
    bool isSuccess = false;

    if(otp.isEmpty){
      return isSuccess;
    }
    _verifyOtpInProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url:'${Urls.verifyOTPUrls}/$_email/$otp',
    );
    if (response.isSuccess && response.responseData['status'] == 'success'){
      _errorMessage = null;
      isSuccess = true;
    }else{
      _errorMessage =  response.errorMessage!;
    }
    _verifyOtpInProgress = true;
    notifyListeners();

    return isSuccess;
  }
}