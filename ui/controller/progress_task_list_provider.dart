import 'package:flutter/widgets.dart';
import '../../data/models/task_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';

class ProgressTaskProvider extends ChangeNotifier{
  bool _getProgressTaskInProgress = false;
  String? _errorMessage;

  List<TaskModel> _progressTaskList = [];


  bool get getProgressTaskInProgress => _getProgressTaskInProgress;
  String? get errorMessage => _errorMessage;

  List<TaskModel> get progressTaskList => _progressTaskList;

  Future<bool> getProgressTaskList() async{
    bool isSuccess = false;

    _getProgressTaskInProgress  = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
        url: Urls.progressTaskListUrl);

    if (response.isSuccess){
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      _progressTaskList = list;
      isSuccess = true;
    }else{
      _errorMessage = response.errorMessage!;
    }
    _getProgressTaskInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}