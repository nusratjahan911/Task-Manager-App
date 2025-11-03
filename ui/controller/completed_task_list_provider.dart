import 'package:flutter/cupertino.dart';
import '../../data/models/task_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';

class CompletedTaskListProvider extends ChangeNotifier{
  bool _getCompletedTaskInProgress  = false;
  String? _errorMessage;

  List<TaskModel> _completedTaskList = [];

  bool get getCompletedTaskInProgress  => _getCompletedTaskInProgress;
  String? get errorMessage => _errorMessage;
  List<TaskModel> get completedTaskList => _completedTaskList;

  Future<bool> getCompletedTaskList() async{
    bool isSuccess = false;

    _getCompletedTaskInProgress  = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
        url: Urls.completedTaskListUrl);

    if (response.isSuccess){
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      _completedTaskList = list;
      isSuccess = true;

    }else{
      _errorMessage = response.errorMessage!;
    }
    _getCompletedTaskInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}