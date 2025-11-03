import 'package:flutter/foundation.dart';

import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';

class ResetPasswordProvider extends ChangeNotifier{
  bool _resetPasswordInProgress = false;
  String? _errorMessage;
  bool get resetPasswordInProgress => _resetPasswordInProgress;
  String? get errorMessage => _errorMessage;

  Future<bool> resetPassword(String email, String otp, String password, String confirmPassword)async{
    bool isSuccess = false;

    if (password.isEmpty || confirmPassword.isEmpty){
      isSuccess = true;
    }
    if(password != confirmPassword){
      isSuccess;
    }
    _resetPasswordInProgress = true;
    _errorMessage = null;
    notifyListeners();

    final ApiResponse response = await ApiCaller.postRequest(
      url:Urls.resetPasswordUrl,
      body: {
        'email': email,
        'otp' : otp,
        'password': password,
      },
    );

    print('Request Body: ${{
      'email': email,
      'otp': otp,
      'password': password,
    }}');

    print('Response: ${response.responseData}');


    if (response.isSuccess && response.responseData['status'] == 'success'){
      _errorMessage = null;
      isSuccess = true;
    }else{
      _errorMessage = response.errorMessage;
    }
    _resetPasswordInProgress = false;
    notifyListeners();

    return isSuccess;

  }
}