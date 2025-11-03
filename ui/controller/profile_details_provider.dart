import 'package:flutter/foundation.dart';

import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';

class ProfileDetailsProvider extends ChangeNotifier{
  bool _profileInProgress = false;
  Map<String, dynamic>? _profileData;
  String? _errorMessage;


  bool get profileInProgress => _profileInProgress;
  Map<String, dynamic>? get profileData => _profileData;
  String? get errorMessage => _errorMessage;

  Future<bool> fetchProfileDetails(String email) async {
    bool isSuccess = false;

    _profileInProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: '${Urls.profileUrls}/$email',
    );

    if (response.isSuccess && response.responseData['status'] == 'success') {
      _profileData = response.responseData['data'];
      _errorMessage = null;
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _profileInProgress = false;
    notifyListeners();
    return isSuccess;
  }

}