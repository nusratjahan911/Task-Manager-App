import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_with_provider/ui/controller/new_task_list_provider.dart';
import '../../data/models/task_model.dart';
import '../../data/models/task_status_count_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import '../widgets/snack_bar_message.dart';
import '../widgets/task_card.dart';
import '../widgets/task_count_by_status_card.dart';
import 'add_new_task_screen.dart';

class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {

  bool _getTaskStatusCountInProgress = false;
  List<TaskStatusCountModel> _taskStatusCountList = [];
  List<TaskModel> _newTaskList= [];



  @override
  void initState() {
    super.initState();
    _getAllTaskStatusCount();
    context.read<NewTaskListProvider>().getNewTasks();
  }


  void _removeTask(index){
    setState(() {
      _newTaskList.removeAt(index);
    });
  }



  Future<void> _getAllTaskStatusCount() async{
    _getTaskStatusCountInProgress  = true;
    setState(() {});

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
    _getTaskStatusCountInProgress = false;
    setState(() {});
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 16),
                SizedBox(
                  height: 90,
                      child: Visibility(
                        visible: _getTaskStatusCountInProgress == false,
                        replacement: CircularProgressIndicator(),
                        child: ListView.separated(
                          itemCount: _taskStatusCountList.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return TaskCountByStatusCard(
                              title: _taskStatusCountList[index].status,
                              count: _taskStatusCountList[index].count,
                            );
                          },
                          separatorBuilder: (context, index) {
                            return SizedBox(
                              width: 4,
                            );
                          },
                        ),
                      )


                ),

                Expanded(
                    child: Consumer<NewTaskListProvider>(
                      builder: (context, newTaskListProvider, _) {
                        return Visibility(
                          visible: newTaskListProvider.newTaskListInProgress == false,
                          replacement:  CircularProgressIndicator(),
                          child: ListView.separated(
                            itemCount: newTaskListProvider.newTaskList.length,
                            itemBuilder: (context, index) {
                              return TaskCard(
                                taskModel: newTaskListProvider.newTaskList[index],
                                label: 'New', color: Colors.blue,
                                refreshParent: () {
                                 context.read<NewTaskListProvider>().getNewTasks();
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
                )
              ],
            )
        ),


        floatingActionButton: FloatingActionButton(
          onPressed: _onTapNewTaskButton,
          child: Icon(Icons.add),
        ),

      );


  }
  void _onTapNewTaskButton (){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddNewTaskScreen()),
    );

  }

}




