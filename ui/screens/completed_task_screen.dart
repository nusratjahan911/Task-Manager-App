import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/ui/controller/completed_task_list_provider.dart';
import '../../data/models/task_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import '../controller/completed_task_list_provider.dart';
import '../widgets/snack_bar_message.dart';
import '../widgets/task_card.dart';

class CompletedTaskScreen extends StatefulWidget {
  const CompletedTaskScreen({super.key});

  @override
  State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
}

class _CompletedTaskScreenState extends State<CompletedTaskScreen> {

  List<TaskModel> _completedTaskList= [];

  @override
  void initState() {
    super.initState();
    _getAllCompletedTask();
    context.read<CompletedTaskListProvider>().getCompletedTaskList();
  }


  Future<void> _getAllCompletedTask() async{
    
    final ApiResponse response = await ApiCaller.getRequest(
        url: Urls.completedTaskListUrl);
    if (response.isSuccess){
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      _completedTaskList = list;

    }else{
      showSnackBarMessage(context, response.errorMessage!);
    }
  }


  void _removeTask(int index){
    setState(() {
      _completedTaskList.removeAt(index);
    });
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Consumer<CompletedTaskListProvider>(
            builder: (context, CompletedTaskListProvider, _) {
              return Visibility(
                visible: CompletedTaskListProvider.getCompletedTaskInProgress == false,
                replacement: CircularProgressIndicator(),
                child: ListView.separated(
                  itemCount: CompletedTaskListProvider.completedTaskList.length,
                  itemBuilder: (context, index) {
                    return TaskCard(label: 'Completed', color: Colors.green,
                      taskModel: CompletedTaskListProvider.completedTaskList[index],
                      refreshParent: () {
                        CompletedTaskListProvider.getCompletedTaskList();
                      }, onDelete: () { _removeTask(index); },
                    );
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




