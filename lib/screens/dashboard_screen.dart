import 'dart:math';
import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../widgets/dashboard_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final Random _randomGenerator = Random();
  final List<String> _availableStatuses = ['Active', 'Pending', 'Done'];
  final List<String> _filterOptions = ['All', 'Active', 'Pending', 'Done'];

  final List<TaskModel> _initialTasks = [
    TaskModel(title: "Task 1", subtitle: "Subtitle 1", status: "Active"),
    TaskModel(title: "Task 2", subtitle: "Subtitle 2", status: "Pending"),
    TaskModel(title: "Task 3", subtitle: "Subtitle 3", status: "Done"),
  ];

  late List<TaskModel> _tasks;
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _tasks = List<TaskModel>.from(_initialTasks);
  }

  List<TaskModel> get _filteredTasks {
    if (_selectedFilter == 'All') {
      return _tasks;
    }
    return _tasks.where((task) => task.status == _selectedFilter).toList();
  }

  void _addNewTask() {
    final int nextTaskNumber = _tasks.length + 1;
    final String randomStatus =
    _availableStatuses[_randomGenerator.nextInt(_availableStatuses.length)];

    setState(() {
      _tasks.add(
        TaskModel(
          title: "Task $nextTaskNumber",
          subtitle: "Subtitle $nextTaskNumber",
          status: randomStatus,
        ),
      );
    });
  }

  Future<void> _resetTasksOnPullToRefresh() async {
    setState(() {
      _tasks = List<TaskModel>.from(_initialTasks);
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<TaskModel> displayedTasks = _filteredTasks;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Dashboard",
          style: TextStyle(fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu, color: Color(0xFF5D1BE5)),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Color(0xFFE8A076),
              child: Icon(Icons.person),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Hello, User",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 16),
            _buildStatusFilterRow(),
            const SizedBox(height: 16),
            Expanded(
              child: Expanded(
                child: RefreshIndicator(
                  onRefresh: _resetTasksOnPullToRefresh,
                  child: displayedTasks.isEmpty
                      ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(height: 100),
                      Center(
                        child: Text(
                          "No tasks available",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  )
                      : ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: displayedTasks.length,
                    itemBuilder: (context, index) {
                      return DashboardCard(task: displayedTasks[index]);
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _addNewTask,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text("Refresh"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusFilterRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _filterOptions.map((filterOption) {
          final bool isSelected = _selectedFilter == filterOption;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(filterOption),
              selected: isSelected,
              selectedColor: const Color(0xFF5D1BE5),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
              ),
              onSelected: (_) {
                setState(() {
                  _selectedFilter = filterOption;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
