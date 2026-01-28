import 'package:flutter/material.dart';
import 'package:tasky/models/task.dart';
import 'package:tasky/models/user.dart';
import 'package:tasky/screens/task_details_screen.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final UserRole userRole;
  final Function(Task) onStatusChanged;
  final VoidCallback? onManageEmployees;

  const TaskCard({
    super.key,
    required this.task,
    required this.userRole,
    required this.onStatusChanged,
    this.onManageEmployees,
  });

  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return Colors.orange.shade400;
      case TaskStatus.inProgress:
        return Colors.blue.shade400;
      case TaskStatus.done:
        return Colors.green.shade400;
    }
  }

  String _getStatusText(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return 'To Do';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.done:
        return 'Done';
    }
  }

  IconData _getStatusIcon(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return Icons.schedule;
      case TaskStatus.inProgress:
        return Icons.play_circle_outline;
      case TaskStatus.done:
        return Icons.check_circle_outline;
    }
  }

  Color _getAssigneeTypeColor(AssigneeType type) {
    switch (type) {
      case AssigneeType.contractor:
        return Colors.orange.shade400;
      case AssigneeType.teacher:
        return Colors.teal.shade400;
    }
  }

  IconData _getAssigneeTypeIcon(AssigneeType type) {
    switch (type) {
      case AssigneeType.contractor:
        return Icons.engineering;
      case AssigneeType.teacher:
        return Icons.school;
    }
  }

  String _getAssigneeTypeText(AssigneeType type) {
    switch (type) {
      case AssigneeType.contractor:
        return 'Contractor';
      case AssigneeType.teacher:
        return 'Teacher';
    }
  }

  IconData _getFileTypeIcon(String fileType) {
    switch (fileType) {
      case 'image':
        return Icons.image;
      case 'video':
        return Icons.video_file;
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'doc':
        return Icons.description;
      case 'excel':
        return Icons.table_chart;
      default:
        return Icons.attach_file;
    }
  }

  Color _getFileTypeColor(String fileType) {
    switch (fileType) {
      case 'image':
        return Colors.green.shade600;
      case 'video':
        return Colors.red.shade600;
      case 'pdf':
        return Colors.red.shade400;
      case 'doc':
        return Colors.blue.shade600;
      case 'excel':
        return Colors.green.shade700;
      default:
        return Colors.grey.shade600;
    }
  }

  @override
  Widget build(BuildContext context) {
    final daysUntilDeadline = task.deadline.difference(DateTime.now()).inDays;
    final isOverdue = daysUntilDeadline < 0;
    final isDueSoon = daysUntilDeadline <= 3 && daysUntilDeadline >= 0;

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              Colors.grey.shade50,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with title, assignee type, and status
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: _getAssigneeTypeColor(task.assigneeType),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _getAssigneeTypeIcon(task.assigneeType),
                                size: 12,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                _getAssigneeTypeText(task.assigneeType),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(task.status),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getStatusIcon(task.status),
                          size: 14,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          _getStatusText(task.status),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Description
              Text(
                task.description,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade700,
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 10),

              // Location details (for contractor tasks)
              if (task.assigneeType == AssigneeType.contractor && (task.classroom != null || task.floor != null)) ...[
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.orange.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 14,
                        color: Colors.orange.shade600,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (task.classroom != null) ...[
                              Text(
                                'Classroom: ${task.classroom}',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange.shade700,
                                ),
                              ),
                            ],
                            if (task.floor != null) ...[
                              Text(
                                'Floor: ${task.floor}',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.orange.shade600,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],

              // Task details
              Row(
                children: [
                  // Deadline
                  Expanded(
                    child: Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          size: 14,
                          color: isOverdue 
                              ? Colors.red.shade400 
                              : isDueSoon 
                                  ? Colors.orange.shade400 
                                  : Colors.grey.shade600,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            'Due: ${task.deadline.day}/${task.deadline.month}/${task.deadline.year}',
                            style: TextStyle(
                              fontSize: 10,
                              color: isOverdue 
                                  ? Colors.red.shade400 
                                  : isDueSoon 
                                      ? Colors.orange.shade400 
                                      : Colors.grey.shade600,
                              fontWeight: isOverdue || isDueSoon ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Assigned by
                  Row(
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 14,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        'By: ${task.assignedBy}',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Assigned employees
              if (task.assignedEmployees.isNotEmpty) ...[
                Row(
                  children: [
                    Icon(
                      Icons.group_outlined,
                      size: 14,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      'Assigned: ${task.assignedEmployees.length} employee${task.assignedEmployees.length > 1 ? 's' : ''}',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],

              // Media files
              if (task.mediaFiles.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.attach_file,
                            size: 14,
                            color: Colors.blue.shade600,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Attachments (${task.mediaFiles.length})',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 3,
                        children: task.mediaFiles.map((media) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.blue.shade200),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _getFileTypeIcon(media.fileType),
                                  size: 12,
                                  color: _getFileTypeColor(media.fileType),
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  media.fileName,
                                  style: TextStyle(
                                    fontSize: 9,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],

              // Action buttons
              Row(
                children: [
                  // View Details button (for all users)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => TaskDetailsScreen(
                              task: task,
                              userRole: userRole,
                            ),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.blue.shade600,
                        side: BorderSide(color: Colors.blue.shade600),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 6),
                      ),
                      child: const Text(
                        'View Details',
                        style: TextStyle(fontSize: 10),
                      ),
                    ),
                  ),
                  
                  const SizedBox(width: 6),
                  
                  // Status change button (for employees)
                  if (userRole == UserRole.employee && task.status != TaskStatus.done)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          TaskStatus newStatus;
                          switch (task.status) {
                            case TaskStatus.todo:
                              newStatus = TaskStatus.inProgress;
                              break;
                            case TaskStatus.inProgress:
                              newStatus = TaskStatus.done;
                              break;
                            case TaskStatus.done:
                              return;
                          }
                          onStatusChanged(task.copyWith(status: newStatus));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple.shade600,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 6),
                        ),
                        child: Text(
                          task.status == TaskStatus.todo ? 'Start Task' : 'Mark Complete',
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                  
                  // Start task button (for teachers)
                  if (userRole == UserRole.teacher && task.status == TaskStatus.todo)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          onStatusChanged(task.copyWith(status: TaskStatus.inProgress));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal.shade600,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 6),
                        ),
                        child: const Text(
                          'Start Task',
                          style: TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                  
                  // Mark completed button (for teachers when task is in progress)
                  if (userRole == UserRole.teacher && task.status == TaskStatus.inProgress)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          onStatusChanged(task.copyWith(status: TaskStatus.done));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade600,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 6),
                        ),
                        child: const Text(
                          'Mark Completed',
                          style: TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                  
                  // Manage employees button (for contractor only)
                  if (userRole == UserRole.contractor && onManageEmployees != null) ...[
                    const SizedBox(width: 6),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: onManageEmployees,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.purple.shade600,
                          side: BorderSide(color: Colors.purple.shade600),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 6),
                        ),
                        child: const Text(
                          'Manage Team',
                          style: TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
} 