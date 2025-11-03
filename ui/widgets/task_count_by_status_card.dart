import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/task_count_by_status_provider.dart';
class TaskCountByStatusCard extends StatefulWidget {
  const TaskCountByStatusCard({
    super.key, required this.title, required this.count,
  });


  final String title;
  final int count;

  @override
  State<TaskCountByStatusCard> createState() => _TaskCountByStatusCardState();
}

class _TaskCountByStatusCardState extends State<TaskCountByStatusCard> {
  @override

  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<TaskCountByStatusProvider>(context, listen: false).getTaskCountByStatus();
    });
  }


  Widget build(BuildContext context) {
        return Consumer<TaskCountByStatusProvider>(
          builder: (context, TaskCountByStatusProvider, _) {
            return Visibility(
              visible: TaskCountByStatusProvider.inProgress,
              replacement: CircularProgressIndicator(),
              child: Card(
                elevation: 0,
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 8),
                  child: Column(
                    children: [
                      Text('${widget.count}',style:Theme.of(context).textTheme.titleLarge ,),
                      Text('${widget.title}',style: TextStyle(color: Colors.grey),),
                    ],
                  ),
                ),
              ),
            );
          }
        );
      }

  }
