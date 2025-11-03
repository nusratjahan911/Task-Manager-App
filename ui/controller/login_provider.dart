import 'package:flutter/cupertino.dart';
import '../../data/models/user_model.dart';

import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import 'auth_controller.dart';

class LoginProvider extends ChangeNotifier {
  bool _loginProgress = false;

  String? _errorMessage;

  bool get loginInProgress => _loginProgress;

  String? get errorMessage => _errorMessage;

  Future<bool> login(String email, String password) async {
    bool isSuccess = false;

    ///by default false

    _loginProgress = true;
    notifyListeners();

    ///data prepare for request
    Map<String, dynamic> requestBody = {"email": email, "password": password};

    /// call API
    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.loginUrl,
      body: requestBody,
    );

    if (response.isSuccess && response.responseData['status'] == 'success') {
      UserModel model = UserModel.fromJson(response.responseData['data']);
      String accessToken = response.responseData['token'];

      ///Save to auth controller
      await AuthController.saveUserData(model, accessToken);

      /// age kono error message thakle oita k null kre dilam
      _errorMessage = null;
      isSuccess = true;
    } else {
      ///jodi if er condition na mile tahole error message show krbe
      _errorMessage = response.errorMessage;

      ///error message ashbe api caller theke
    }

    ///sob operation sesh a progress k false kre dilam
    _loginProgress = false;
    notifyListeners();

    return isSuccess;
  }
}
