import 'package:flutter/material.dart';
import 'package:tasky/models/user.dart';
import 'package:tasky/models/task.dart';
import 'package:tasky/widgets/task_card.dart';
import 'package:tasky/widgets/manage_employees_dialog.dart';
import 'package:tasky/screens/assign_task_screen.dart';
import 'package:tasky/screens/user_list_screen.dart';
import 'package:tasky/screens/task_management_screen.dart';

class DashboardScreen extends StatefulWidget {
  final User user;

  const DashboardScreen({super.key, required this.user});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Task> tasks = [];
  List<User> employees = [];
  List<User> teachers = [];
  List<User> contractors = [];
  AssigneeType? _selectedFilter;

  @override
  void initState() {
    super.initState();
    _loadMockData();
  }

  void _loadMockData() {
    // Mock data for demonstration
    employees = [
      User(id: '1', name: 'John Doe', email: 'john@example.com', role: UserRole.employee),
      User(id: '2', name: 'Jane Smith', email: 'jane@example.com', role: UserRole.employee),
      User(id: '3', name: 'Mike Johnson', email: 'mike@example.com', role: UserRole.employee),
      User(id: '4', name: 'Sarah Wilson', email: 'sarah@example.com', role: UserRole.employee),
      User(id: '5', name: 'David Brown', email: 'david@example.com', role: UserRole.employee),
      User(id: '6', name: 'Emily Davis', email: 'emily@example.com', role: UserRole.employee),
    ];

    teachers = [
      User(id: 't1', name: 'Dr. Robert Wilson', email: 'robert@example.com', role: UserRole.teacher),
      User(id: 't2', name: 'Prof. Lisa Anderson', email: 'lisa@example.com', role: UserRole.teacher),
      User(id: 't3', name: 'Mr. James Taylor', email: 'james@example.com', role: UserRole.teacher),
      User(id: 't4', name: 'Ms. Maria Garcia', email: 'maria@example.com', role: UserRole.teacher),
    ];

    contractors = [
      User(id: 'c1', name: 'Alex Construction', email: 'alex@example.com', role: UserRole.contractor),
      User(id: 'c2', name: 'Tech Solutions Ltd', email: 'tech@example.com', role: UserRole.contractor),
      User(id: 'c3', name: 'Maintenance Pro', email: 'maintenance@example.com', role: UserRole.contractor),
    ];

    tasks = [
      Task(
        id: '1',
        title: 'Repair Classroom Lighting',
        description: 'Fix the broken lights in Room 101 and replace faulty switches',
        deadline: DateTime.now().add(const Duration(days: 7)),
        assignedBy: 'Owner',
        assigneeType: AssigneeType.contractor,
        assignedEmployees: ['1', '2'],
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        classroom: 'Room 101',
        floor: '1st Floor',
        mediaFiles: [
          TaskMedia(
            id: '1',
            url: 'mock_url',
            fileName: 'lighting_issue.jpg',
            fileType: 'image',
            uploadedAt: DateTime.now().subtract(const Duration(days: 1)),
          ),
        ],
      ),
      Task(
        id: '2',
        title: 'Mathematics Curriculum Review',
        description: 'Review and update the mathematics curriculum for Grade 10 students',
        deadline: DateTime.now().add(const Duration(days: 14)),
        status: TaskStatus.inProgress,
        assignedBy: 'Admin',
        assigneeType: AssigneeType.teacher,
        assignedEmployees: ['3'],
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        mediaFiles: [
          TaskMedia(
            id: '2',
            url: 'mock_url',
            fileName: 'math_curriculum.pdf',
            fileType: 'pdf',
            uploadedAt: DateTime.now().subtract(const Duration(days: 3)),
          ),
        ],
      ),
      Task(
        id: '3',
        title: 'Install New Projector',
        description: 'Install and configure new projector system in Science Lab',
        deadline: DateTime.now().add(const Duration(days: 3)),
        status: TaskStatus.done,
        assignedBy: 'Contractor',
        assigneeType: AssigneeType.contractor,
        assignedEmployees: ['1', '4'],
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        classroom: 'Science Lab',
        floor: '2nd Floor',
        mediaFiles: [
          TaskMedia(
            id: '3',
            url: 'mock_url',
            fileName: 'projector_installation.mp4',
            fileType: 'video',
            uploadedAt: DateTime.now().subtract(const Duration(days: 8)),
          ),
        ],
      ),
      Task(
        id: '4',
        title: 'English Literature Assessment',
        description: 'Create assessment materials for Shakespeare unit',
        deadline: DateTime.now().add(const Duration(days: 5)),
        assignedBy: 'Admin',
        assigneeType: AssigneeType.teacher,
        assignedEmployees: ['2'],
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        mediaFiles: [
          TaskMedia(
            id: '4',
            url: 'mock_url',
            fileName: 'shakespeare_materials.docx',
            fileType: 'doc',
            uploadedAt: DateTime.now().subtract(const Duration(hours: 12)),
          ),
        ],
      ),
      Task(
        id: '5',
        title: 'Library Renovation',
        description: 'Complete renovation of the main library including new furniture and lighting',
        deadline: DateTime.now().add(const Duration(days: 21)),
        status: TaskStatus.inProgress,
        assignedBy: 'Owner',
        assigneeType: AssigneeType.contractor,
        assignedEmployees: ['5', '6'],
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
        classroom: 'Main Library',
        floor: 'Ground Floor',
        mediaFiles: [
          TaskMedia(
            id: '5',
            url: 'mock_url',
            fileName: 'library_plan.pdf',
            fileType: 'pdf',
            uploadedAt: DateTime.now().subtract(const Duration(days: 6)),
          ),
        ],
      ),
      Task(
        id: '6',
        title: 'Science Lab Equipment Setup',
        description: 'Set up new laboratory equipment for Chemistry department',
        deadline: DateTime.now().add(const Duration(days: 10)),
        status: TaskStatus.done,
        assignedBy: 'Admin',
        assigneeType: AssigneeType.contractor,
        assignedEmployees: ['3'],
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        classroom: 'Chemistry Lab',
        floor: '1st Floor',
        mediaFiles: [
          TaskMedia(
            id: '6',
            url: 'mock_url',
            fileName: 'equipment_list.xlsx',
            fileType: 'excel',
            uploadedAt: DateTime.now().subtract(const Duration(days: 14)),
          ),
        ],
      ),
    ];
  }

  void _addTask(Task task) {
    setState(() {
      tasks.add(task);
    });
  }

  void _updateTask(Task updatedTask) {
    setState(() {
      final index = tasks.indexWhere((task) => task.id == updatedTask.id);
      if (index != -1) {
        tasks[index] = updatedTask;
      }
    });
  }

  void _showAssignTaskScreen() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AssignTaskScreen(assignedBy: widget.user.name),
      ),
    );
    
    if (result != null && result is Task) {
      _addTask(result);
    }
  }

  void _showManageEmployeesDialog(Task task) {
    showDialog(
      context: context,
      builder: (context) => ManageEmployeesDialog(
        task: task,
        employees: employees,
        onTaskUpdated: _updateTask,
      ),
    );
  }

  void _navigateToUserList(UserRole userRole) {
    List<User> usersToShow = [];
    String title = '';
    
    switch (userRole) {
      case UserRole.employee:
        usersToShow = employees;
        title = 'Employees';
        break;
      case UserRole.teacher:
        usersToShow = teachers;
        title = 'Teachers';
        break;
      case UserRole.contractor:
        usersToShow = contractors;
        title = 'Contractors';
        break;
      default:
        return;
    }
    
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => UserListScreen(
          users: usersToShow,
          title: title,
          userRole: userRole,
        ),
      ),
    );
  }

  void _navigateToTaskManagement(TaskStatus? status) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => TaskManagementScreen(
          tasks: tasks,
          initialStatus: status,
          userRole: widget.user.role,
          onTaskUpdated: _updateTask,
          employees: employees,
        ),
      ),
    );
  }

  List<Task> _getFilteredTasks() {
    List<Task> filteredTasks = [];
    
    switch (widget.user.role) {
      case UserRole.owner:
      case UserRole.admin:
        filteredTasks = tasks;
        if (_selectedFilter != null) {
          filteredTasks = filteredTasks.where((task) => task.assigneeType == _selectedFilter).toList();
        }
        break;
      case UserRole.contractor:
        filteredTasks = tasks.where((task) => 
          task.assigneeType == AssigneeType.contractor && 
          (task.assignedBy == 'Owner' || task.assignedBy == 'Admin')
        ).toList();
        break;
      case UserRole.teacher:
        filteredTasks = tasks.where((task) => 
          task.assigneeType == AssigneeType.teacher && 
          (task.assignedBy == 'Owner' || task.assignedBy == 'Admin')
        ).toList();
        break;
      case UserRole.employee:
        filteredTasks = tasks.where((task) => task.assignedEmployees.contains(widget.user.id)).toList();
        break;
    }
    
    return filteredTasks;
  }

  // Statistics methods
  int _getTotalTasks() => tasks.length;
  int _getCompletedTasks() => tasks.where((task) => task.status == TaskStatus.done).length;
  int _getOngoingTasks() => tasks.where((task) => task.status == TaskStatus.inProgress).length;
  int _getPendingTasks() => tasks.where((task) => task.status == TaskStatus.todo).length;
  int _getTotalEmployees() => employees.length;
  int _getTotalTeachers() => teachers.length;
  int _getTotalContractors() => contractors.length;

  @override
  Widget build(BuildContext context) {
    final filteredTasks = _getFilteredTasks();
    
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
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.exit_to_app,
                    color: Colors.red.shade600,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Exit App',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            content: const Text(
              'Are you sure you want to exit from this app?',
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
                  backgroundColor: Colors.red.shade600,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Exit',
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
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white,
                        child: Icon(
                          _getRoleIcon(widget.user.role),
                          size: 24,
                          color: Colors.purple.shade600,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome, ${widget.user.name}!',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              widget.user.displayName,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacementNamed('/auth');
                        },
                        icon: const Icon(Icons.logout, color: Colors.white, size: 20),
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
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Statistics Section (for Owner/Admin only)
                        if (widget.user.role == UserRole.owner || widget.user.role == UserRole.admin) ...[
                          Container(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Dashboard Overview',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    ElevatedButton.icon(
                                      onPressed: _showAssignTaskScreen,
                                      icon: const Icon(Icons.add, color: Colors.white, size: 16),
                                      label: const Text('Assign Task', style: TextStyle(fontSize: 12)),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.purple.shade600,
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                // Task Statistics
                                const Text(
                                  'Task Statistics',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildStatCard(
                                        'Total Tasks',
                                        _getTotalTasks().toString(),
                                        Icons.task_alt,
                                        Colors.blue.shade600,
                                        () => _navigateToTaskManagement(null),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _buildStatCard(
                                        'Completed',
                                        _getCompletedTasks().toString(),
                                        Icons.check_circle,
                                        Colors.green.shade600,
                                        () => _navigateToTaskManagement(TaskStatus.done),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildStatCard(
                                        'In Progress',
                                        _getOngoingTasks().toString(),
                                        Icons.play_circle,
                                        Colors.orange.shade600,
                                        () => _navigateToTaskManagement(TaskStatus.inProgress),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _buildStatCard(
                                        'Pending',
                                        _getPendingTasks().toString(),
                                        Icons.schedule,
                                        Colors.red.shade600,
                                        () => _navigateToTaskManagement(TaskStatus.todo),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),

                                // User Statistics
                                const Text(
                                  'User Management',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildStatCard(
                                        'Employees',
                                        _getTotalEmployees().toString(),
                                        Icons.people,
                                        Colors.purple.shade600,
                                        () => _navigateToUserList(UserRole.employee),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _buildStatCard(
                                        'Teachers',
                                        _getTotalTeachers().toString(),
                                        Icons.school,
                                        Colors.teal.shade600,
                                        () => _navigateToUserList(UserRole.teacher),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildStatCard(
                                        'Contractors',
                                        _getTotalContractors().toString(),
                                        Icons.engineering,
                                        Colors.indigo.shade600,
                                        () => _navigateToUserList(UserRole.contractor),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Container(), // Empty space for alignment
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ] else ...[
                          // Title and Action Button for other roles
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _getDashboardTitle(),
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      if (widget.user.role == UserRole.owner || widget.user.role == UserRole.admin)
                                        Text(
                                          'Filter by assignee type',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                if (widget.user.role == UserRole.owner || widget.user.role == UserRole.admin)
                                  ElevatedButton.icon(
                                    onPressed: _showAssignTaskScreen,
                                    icon: const Icon(Icons.add, color: Colors.white, size: 16),
                                    label: const Text('Assign Task', style: TextStyle(fontSize: 12)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.purple.shade600,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          // Filter for Owner/Admin
                          if (widget.user.role == UserRole.owner || widget.user.role == UserRole.admin) ...[
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: DropdownButtonFormField<AssigneeType?>(
                                      value: _selectedFilter,
                                      decoration: InputDecoration(
                                        labelText: 'Filter by Type',
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        filled: true,
                                        fillColor: Colors.grey.shade50,
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                        labelStyle: const TextStyle(fontSize: 12),
                                      ),
                                      items: const [
                                        DropdownMenuItem(
                                          value: null,
                                          child: Text('All Tasks', style: TextStyle(fontSize: 12)),
                                        ),
                                        DropdownMenuItem(
                                          value: AssigneeType.contractor,
                                          child: Row(
                                            children: [
                                              Icon(Icons.engineering, size: 16),
                                              SizedBox(width: 6),
                                              Text('Contractor', style: TextStyle(fontSize: 12)),
                                            ],
                                          ),
                                        ),
                                        DropdownMenuItem(
                                          value: AssigneeType.teacher,
                                          child: Row(
                                            children: [
                                              Icon(Icons.school, size: 16),
                                              SizedBox(width: 6),
                                              Text('Teacher', style: TextStyle(fontSize: 12)),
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
                            const SizedBox(height: 16),
                          ],
                        ],

                        // Tasks List
                        Expanded(
                          child: filteredTasks.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        _getEmptyStateIcon(widget.user.role),
                                        size: 48,
                                        color: Colors.grey.shade400,
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        _getEmptyStateMessage(widget.user.role),
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  itemCount: filteredTasks.length,
                                  itemBuilder: (context, index) {
                                    final task = filteredTasks[index];
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: TaskCard(
                                        task: task,
                                        userRole: widget.user.role,
                                        onStatusChanged: _updateTask,
                                        onManageEmployees: widget.user.role == UserRole.contractor
                                            ? () => _showManageEmployeesDialog(task)
                                            : null,
                                      ),
                                    );
                                  },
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

  Widget _buildStatCard(String title, String count, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withOpacity(0.1),
              color.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 20,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    count,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  'Tap to view',
                  style: TextStyle(
                    fontSize: 11,
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 10,
                  color: color,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getRoleIcon(UserRole role) {
    switch (role) {
      case UserRole.owner:
        return Icons.admin_panel_settings;
      case UserRole.admin:
        return Icons.manage_accounts;
      case UserRole.contractor:
        return Icons.engineering;
      case UserRole.teacher:
        return Icons.school;
      case UserRole.employee:
        return Icons.person;
    }
  }

  String _getDashboardTitle() {
    switch (widget.user.role) {
      case UserRole.owner:
      case UserRole.admin:
        return 'All Tasks';
      case UserRole.contractor:
        return 'Contractor Tasks';
      case UserRole.teacher:
        return 'Academic Tasks';
      case UserRole.employee:
        return 'My Tasks';
    }
  }

  IconData _getEmptyStateIcon(UserRole role) {
    switch (role) {
      case UserRole.owner:
      case UserRole.admin:
        return Icons.task_alt;
      case UserRole.contractor:
        return Icons.engineering;
      case UserRole.teacher:
        return Icons.school;
      case UserRole.employee:
        return Icons.person;
    }
  }

  String _getEmptyStateMessage(UserRole role) {
    switch (role) {
      case UserRole.owner:
      case UserRole.admin:
        return 'No tasks available';
      case UserRole.contractor:
        return 'No contractor tasks assigned';
      case UserRole.teacher:
        return 'No academic tasks assigned';
      case UserRole.employee:
        return 'No tasks assigned to you';
    }
  }
} 