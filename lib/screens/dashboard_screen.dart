import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../widgets/dashboard_card.dart';
import 'dart:math';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final Random _random = Random();
  final List<String> _statuses = ['Active', 'Pending', 'Done'];
  final List<String> _filters = ['All', 'Active', 'Pending', 'Done'];

  String _selectedFilter = 'All';
  int _selectedNavIndex = 0;

  final List<TaskModel> _initialTasks = [
    TaskModel(
      title: "System Performance",
      subtitle: "Real-time optimization task",
      status: "Active",
    ),
    TaskModel(
      title: "Weekly Review",
      subtitle: "Waiting for approval",
      status: "Pending",
    ),
    TaskModel(
      title: "Database Backup",
      subtitle: "Completed 2 hours ago",
      status: "Done",
    ),
    TaskModel(
      title: "User Feedback",
      subtitle: "Processing incoming data",
      status: "Active",
    ),
  ];

  late List<TaskModel> tasks;

  @override
  void initState() {
    super.initState();
    tasks = List<TaskModel>.from(_initialTasks);
  }

  List<TaskModel> get _filteredTasks {
    if (_selectedFilter == 'All') return tasks;
    return tasks.where((task) => task.status == _selectedFilter).toList();
  }

  void _addNewTask() {
    final int nextNumber = tasks.length + 1;
    final String randomStatus = _statuses[_random.nextInt(_statuses.length)];
    setState(() {
      tasks.add(
        TaskModel(
          title: "Task $nextNumber",
          subtitle: "Subtitle $nextNumber",
          status: randomStatus,
        ),
      );
    });
  }

  Future<void> _onPullToRefresh() async {
    setState(() {
      tasks = List<TaskModel>.from(_initialTasks);
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryPurple = Color(0xFF6200EE);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Dashboard",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: primaryPurple,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu, color: primaryPurple),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Color(0xFFE8B796),
              child: Icon(Icons.person, color: Color(0xFF8D5B3C)),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Hello, User",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F1F1F),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Check your recent activity today.",
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 20),

            // Filter Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _filters.map((filter) {
                  final bool isSelected = _selectedFilter == filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? primaryPurple
                              : const Color(0xFFEAECEF),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Text(
                          filter,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF374151),
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),

            // Task List with Pull to Refresh
            Expanded(
              child: RefreshIndicator(
                color: primaryPurple,
                onRefresh: _onPullToRefresh,
                child: _filteredTasks.isEmpty
                    ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [
                    SizedBox(height: 100),
                    Center(
                      child: Text(
                        "No tasks available",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ),
                  ],
                )
                    : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: _filteredTasks.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: DashboardCard(task: _filteredTasks[index]),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Styled Refresh Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _addNewTask,
                icon: const Icon(Icons.refresh, color: Colors.white, size: 20),
                label: const Text(
                  "Refresh",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryPurple,
                  elevation: 4,
                  shadowColor: primaryPurple.withOpacity(0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // Custom Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.grid_view_rounded, "HOME", primaryPurple),
              _buildNavItem(1, Icons.bar_chart_rounded, "INSIGHTS", primaryPurple),
              _buildNavItem(2, Icons.inventory_2_outlined, "PROJECTS", primaryPurple),
              _buildNavItem(3, Icons.person_outline, "ACCOUNT", primaryPurple),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
      int index, IconData icon, String label, Color activeColor) {
    final bool isSelected = _selectedNavIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedNavIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? activeColor.withOpacity(0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? activeColor : const Color(0xFF94A3B8),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? activeColor : const Color(0xFF94A3B8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
