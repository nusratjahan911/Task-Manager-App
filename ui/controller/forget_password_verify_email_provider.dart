import 'package:flutter/widgets.dart';

import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';

class ForgetPasswordVerifyEmailProvider extends ChangeNotifier{
  bool _verifyEmailInProgress = false;
  String? _errorMessage;

  bool get verifyEmailInProgress => _verifyEmailInProgress;
  String? get errorMessage => _errorMessage;


  Future<bool> sendVerificationEmail(String email) async{
    bool isSuccess = false;

    if(email.isEmpty){
      return isSuccess;
    }

    _verifyEmailInProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: '${Urls.verifyEmailUrl}/$email',);

    if(response.isSuccess && response.responseData['status'] == 'success'){
      _errorMessage = null;
      isSuccess = true;
    }else{
      _errorMessage =  response.errorMessage!;
    }
    _verifyEmailInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}