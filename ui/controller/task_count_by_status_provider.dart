import 'package:flutter/foundation.dart';

import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';

class TaskCountByStatusProvider extends ChangeNotifier{
  bool _inProgress = false;
  String? _errorMessage;
  Map<String, int> _taskCount = {};

  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;
  Map<String, int> get taskCount => _taskCount;

  Future<bool> getTaskCountByStatus() async {
    _inProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.taskStatusCountUrl,
    );

    bool isSuccess = false;

    if (response.isSuccess) {
      final Map<String, dynamic> data = response.responseData['data'];

      _taskCount = {
        'New': data['New'] ?? 0,
        'Progress': data['Progress'] ?? 0,
        'Completed': data['Completed'] ?? 0,
        'Cancelled': data['Cancelled'] ?? 0,
      };

      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _inProgress = false;
    notifyListeners();

    return isSuccess;
  }

}