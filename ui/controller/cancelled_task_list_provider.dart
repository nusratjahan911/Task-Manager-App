import 'package:flutter/material.dart';

import '../../data/models/task_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';

class CancelledTaskListProvider extends ChangeNotifier{
  bool _getCancelledTaskInProgress = false;
  List  _cancelledTaskList =[];
  String? _errorMessage;

  bool get getCancelledTaskInProgress => _getCancelledTaskInProgress;
  List  get cancelledTaskList =>  _cancelledTaskList;
  String? get errorMessage => _errorMessage;

  Future<bool> getCompletedTaskList() async{
    bool isSuccess = false;

    _getCancelledTaskInProgress  = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
        url: Urls.cancelledTaskListUrl);
    if (response.isSuccess){
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      _cancelledTaskList = list;
      isSuccess = true;

    }else{
      _errorMessage = response.errorMessage!;
    }
    _getCancelledTaskInProgress = false;
    notifyListeners();
    return isSuccess;
  }
}