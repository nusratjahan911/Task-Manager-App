import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';

import '../../data/models/user_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import 'auth_controller.dart';

class UpdateProfileProvider extends ChangeNotifier{

  bool _updateProfileInProgress = false;
  String? _errorMessage;
  File? _selectedImage;


  bool get updateProfileInProgress => _updateProfileInProgress;
  String? get errorMessage => _errorMessage;
  File? get selectedImage => _selectedImage;




  Future<bool> updateProfile(
      String email,String firstName, String lastName, String mobile, String? password)
  async {
    bool isSuccess = false;
    _updateProfileInProgress = true;
    notifyListeners();

    final Map<String, dynamic> requestBody = {
      "email" : email,
      "firstName" : firstName,
      "lastName" : lastName,
      "mobile" : mobile,
    };


    if(password != null && password.isNotEmpty){
      requestBody['password'] = password;
    }

    String? encodedPhoto ;

    if(_selectedImage != null){
      List<int> bytes = await _selectedImage!.readAsBytes();
      encodedPhoto = jsonEncode(bytes);
      requestBody['photo'] = encodedPhoto;
    }
    final ApiResponse response = await ApiCaller.postRequest(
        url:Urls.updateProfileUrl, body: requestBody);

    _updateProfileInProgress = false;
    notifyListeners();

    if(response.isSuccess){
      UserModel model = UserModel(id: AuthController.userModel!.id,
        email: email,
        firstName: firstName,
        lastName: lastName,
        mobile: mobile,
        photo: encodedPhoto ?? AuthController.userModel!.photo,
        //photo: encodedPhoto ?? AuthController.userModel!.photo,
      );
      await AuthController.updateUserData(model);

    _errorMessage = null;
    isSuccess = true;
    }else{
      _errorMessage = response.errorMessage;
    }
    _updateProfileInProgress = false;
    notifyListeners();

    return isSuccess;
  }

}