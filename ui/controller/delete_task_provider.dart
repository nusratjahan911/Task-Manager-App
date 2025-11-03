import 'package:flutter/widgets.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';

class DeleteTaskProvider extends ChangeNotifier{
  bool _deleteInProgress = false;
  String? _errorMessage;

  bool get deleteInProgress => _deleteInProgress;
  String? get errorMessage => _errorMessage;

  Future<bool> deleteTask(String taskId) async {
    bool isSuccess = false;

    _deleteInProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: '${Urls.deleteTaskListUrl}/$taskId',
    );
    if (response.isSuccess) {
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _deleteInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}