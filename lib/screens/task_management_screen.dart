import 'package:flutter/material.dart';
import 'package:tasky/models/task.dart';
import 'package:tasky/models/user.dart';
import 'package:tasky/widgets/task_card.dart';
import 'package:tasky/widgets/manage_employees_dialog.dart';

class TaskManagementScreen extends StatefulWidget {
  final List<Task> tasks;
  final TaskStatus? initialStatus;
  final UserRole userRole;
  final Function(Task) onTaskUpdated;
  final List<User> employees;

  const TaskManagementScreen({
    super.key,
    required this.tasks,
    this.initialStatus,
    required this.userRole,
    required this.onTaskUpdated,
    required this.employees,
  });

  @override
  State<TaskManagementScreen> createState() => _TaskManagementScreenState();
}

class _TaskManagementScreenState extends State<TaskManagementScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  AssigneeType? _selectedFilter;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    
    // Set initial tab based on status
    if (widget.initialStatus != null) {
      switch (widget.initialStatus!) {
        case TaskStatus.todo:
          _tabController.index = 0;
          break;
        case TaskStatus.inProgress:
          _tabController.index = 1;
          break;
        case TaskStatus.done:
          _tabController.index = 2;
          break;
      }
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showManageEmployeesDialog(Task task) {
    showDialog(
      context: context,
      builder: (context) => ManageEmployeesDialog(
        task: task,
        employees: widget.employees,
        onTaskUpdated: widget.onTaskUpdated,
      ),
    );
  }

  List<Task> _getFilteredTasks(TaskStatus status) {
    List<Task> filteredTasks = widget.tasks.where((task) => task.status == status).toList();
    
    // Apply assignee type filter if selected
    if (_selectedFilter != null) {
      filteredTasks = filteredTasks.where((task) => task.assigneeType == _selectedFilter).toList();
    }
    
    return filteredTasks;
  }

  String _getStatusTitle(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return 'Pending';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.done:
        return 'Completed';
    }
  }

  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return Colors.red.shade600;
      case TaskStatus.inProgress:
        return Colors.orange.shade600;
      case TaskStatus.done:
        return Colors.green.shade600;
    }
  }

  IconData _getStatusIcon(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return Icons.schedule;
      case TaskStatus.inProgress:
        return Icons.play_circle;
      case TaskStatus.done:
        return Icons.check_circle;
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.arrow_back,
                    color: Colors.blue.shade600,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Go Back',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            content: const Text(
              'Are you sure you want to go back to the dashboard?',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.grey.shade600,
                ),
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Go Back',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
            actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          ),
        ) ?? false;
      },
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF667eea),
                Color(0xFF764ba2),
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Task Management',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Manage and track all tasks',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.task_alt,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Filter Section
                        Container(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField<AssigneeType?>(
                                  value: _selectedFilter,
                                  decoration: InputDecoration(
                                    labelText: 'Filter by Type',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey.shade50,
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  ),
                                  items: const [
                                    DropdownMenuItem(
                                      value: null,
                                      child: Text('All Types'),
                                    ),
                                    DropdownMenuItem(
                                      value: AssigneeType.contractor,
                                      child: Row(
                                        children: [
                                          Icon(Icons.engineering, size: 16),
                                          SizedBox(width: 6),
                                          Text('Contractor'),
                                        ],
                                      ),
                                    ),
                                    DropdownMenuItem(
                                      value: AssigneeType.teacher,
                                      child: Row(
                                        children: [
                                          Icon(Icons.school, size: 16),
                                          SizedBox(width: 6),
                                          Text('Teacher'),
                                        ],
                                      ),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedFilter = value;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Tab Bar
                        TabBar(
                          controller: _tabController,
                          indicatorColor: const Color(0xFF764ba2),
                          labelColor: const Color(0xFF764ba2),
                          unselectedLabelColor: Colors.grey.shade600,
                          labelStyle: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                          unselectedLabelStyle: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                          tabs: [
                            _buildTab(TaskStatus.todo),
                            _buildTab(TaskStatus.inProgress),
                            _buildTab(TaskStatus.done),
                          ],
                        ),

                        // Tab Views
                        Expanded(
                          child: TabBarView(
                            controller: _tabController,
                            children: [
                              _buildTaskList(TaskStatus.todo),
                              _buildTaskList(TaskStatus.inProgress),
                              _buildTaskList(TaskStatus.done),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTab(TaskStatus status) {
    final tasks = _getFilteredTasks(status);
    return Tab(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          '${_getStatusTitle(status)} (${tasks.length})',
          style: TextStyle(
            color: tasks.isEmpty ? Colors.grey.shade400 : null,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildTaskList(TaskStatus status) {
    final tasks = _getFilteredTasks(status);
    
    return tasks.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _getStatusColor(status).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getStatusIcon(status),
                    size: 48,
                    color: _getStatusColor(status).withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'No ${_getStatusTitle(status).toLowerCase()} tasks',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tasks with ${_getStatusTitle(status).toLowerCase()} status will appear here',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: _getStatusColor(status).withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TaskCard(
                  task: task,
                  userRole: widget.userRole,
                  onStatusChanged: widget.onTaskUpdated,
                  onManageEmployees: widget.userRole == UserRole.contractor
                      ? () => _showManageEmployeesDialog(task)
                      : null,
                ),
              );
            },
          );
  }
} 