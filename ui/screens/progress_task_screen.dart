import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/ui/controller/progress_task_list_provider.dart';
import '../../data/models/task_model.dart';
import '../../data/models/task_status_count_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import '../controller/progress_task_list_provider.dart';
import '../widgets/snack_bar_message.dart';
import '../widgets/task_card.dart';

class ProgressTaskScreen extends StatefulWidget {
  const ProgressTaskScreen({super.key});

  @override
  State<ProgressTaskScreen> createState() => _ProgressTaskScreenState();
}

class _ProgressTaskScreenState extends State<ProgressTaskScreen> {

  List<TaskStatusCountModel> _taskStatusCountList = [];
  List<TaskModel> _progressTaskList= [];

  @override
  void initState() {
    super.initState();
    _getAllTaskStatusCount();
    context.read<ProgressTaskProvider>().getProgressTaskList();
  }


  Future<void> _getAllTaskStatusCount() async{

    final ApiResponse response = await ApiCaller.getRequest(
        url: Urls.taskStatusCountUrl);

    if (response.isSuccess){
      List<TaskStatusCountModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData['data']){
        list.add(TaskStatusCountModel.fromJson(jsonData));
      }
      _taskStatusCountList = list;

    }else{
      showSnackBarMessage(context, response.errorMessage!);
    }

  }





  void _removeTask(int index){
    setState(() {
      _progressTaskList.removeAt(index);
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Consumer<ProgressTaskProvider>(
            builder: (context, ProgressTaskProvider, _) {
              return Visibility(
                visible: ProgressTaskProvider.getProgressTaskInProgress == false,
                replacement: CircularProgressIndicator(),
                child: ListView.separated(
                  itemCount: ProgressTaskProvider.progressTaskList.length,
                  itemBuilder: (context, index) {
                    return TaskCard(label: 'Progress', color: Colors.purpleAccent, taskModel: ProgressTaskProvider.progressTaskList[index],
                      refreshParent: () {
                        ProgressTaskProvider.getProgressTaskList();
                      }, onDelete: () {
                        _removeTask(index);
                      },);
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




