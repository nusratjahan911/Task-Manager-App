import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/ui/controller/cancelled_task_list_provider.dart';
import '../../data/models/task_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import '../widgets/snack_bar_message.dart';
import '../widgets/task_card.dart';

class CancelledTaskScreen extends StatefulWidget {
  const CancelledTaskScreen({super.key});

  @override
  State<CancelledTaskScreen> createState() => _CancelledTaskScreenState();
}

class _CancelledTaskScreenState extends State<CancelledTaskScreen> {

  List<TaskModel> _cancelledTaskList= [];

  @override
  void initState() {
    super.initState();
    _getAllCompletedTask();
    context.read<CancelledTaskListProvider>().getCompletedTaskList();
  }




  Future<void> _getAllCompletedTask() async{

    final ApiResponse response = await ApiCaller.getRequest(
        url: Urls.cancelledTaskListUrl);
    if (response.isSuccess){
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      _cancelledTaskList = list;
    }else{
      showSnackBarMessage(context, response.errorMessage!);
    }
  }

  void _removeTask(int index){
    setState(() {
      _cancelledTaskList.removeAt(index);
    });
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Consumer<CancelledTaskListProvider>(
            builder: (context, CancelledTaskListProvider, _) {
              return Visibility(
                visible: CancelledTaskListProvider.getCancelledTaskInProgress ==  false,
                replacement: CircularProgressIndicator(),
                child: ListView.separated(
                  itemCount: CancelledTaskListProvider.cancelledTaskList.length,
                  itemBuilder: (context, index) {
                    return TaskCard(label: 'Cancelled', color: Colors.red,
                      taskModel: CancelledTaskListProvider.cancelledTaskList[index],
                      refreshParent: () {
                        CancelledTaskListProvider.getCompletedTaskList();
                      }, onDelete: () { _removeTask(index); },);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 8);
                  },
                ),
              );
            }
          )
      ),
    );
  }
}




