import 'package:flutter/foundation.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';

class UpdateTaskStatusProvider extends ChangeNotifier{
  bool _inProgress = false;
  String? _errorMessage;


  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;

  Future<bool> updateTaskStatus( String id, String newStatus) async {
    _inProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.updateTaskStatusUrl(id, newStatus),
    );

    _inProgress = false;
    notifyListeners();

    if (response.isSuccess) {
      return true;
    } else {
      _errorMessage = response.errorMessage;
      return false;
    }
  }
}