import '../models/task_model.dart';
import '../models/notification_model.dart';

class StaticData {
  static List<TaskModel> getTasks() {
    return [
      TaskModel(
        id: '1',
        title: 'Complete Project Proposal',
        description: 'Write and submit the project proposal for the new client engagement. Include timeline, budget estimates, and resource requirements.',
        dueDate: DateTime.now().add(const Duration(days: 2)),
        priority: TaskPriority.high,
        status: TaskStatus.inProgress,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
      TaskModel(
        id: '2',
        title: 'Review Code Changes',
        description: 'Review pull requests from the development team. Focus on code quality and adherence to coding standards.',
        dueDate: DateTime.now().add(const Duration(days: 1)),
        priority: TaskPriority.medium,
        status: TaskStatus.pending,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      TaskModel(
        id: '3',
        title: 'Update Documentation',
        description: 'Update the API documentation with new endpoints and examples. Ensure all parameters are well documented.',
        dueDate: DateTime.now().add(const Duration(days: 5)),
        priority: TaskPriority.low,
        status: TaskStatus.pending,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      TaskModel(
        id: '4',
        title: 'Team Meeting Preparation',
        description: 'Prepare agenda and presentation slides for the weekly team meeting. Include progress updates and blockers.',
        dueDate: DateTime.now(),
        priority: TaskPriority.high,
        status: TaskStatus.completed,
        createdAt: DateTime.now().subtract(const Duration(days: 4)),
      ),
      TaskModel(
        id: '5',
        title: 'Fix Bug in Login Module',
        description: 'Investigate and fix the authentication bug reported by QA team. Users are experiencing random logouts.',
        dueDate: DateTime.now().subtract(const Duration(days: 1)),
        priority: TaskPriority.high,
        status: TaskStatus.inProgress,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      TaskModel(
        id: '6',
        title: 'Design System Review',
        description: 'Review and update the design system components. Ensure consistency across all UI elements.',
        dueDate: DateTime.now().add(const Duration(days: 7)),
        priority: TaskPriority.medium,
        status: TaskStatus.pending,
        createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      ),
      TaskModel(
        id: '7',
        title: 'Client Feedback Analysis',
        description: 'Analyze client feedback from the latest release. Compile a report with actionable insights.',
        dueDate: DateTime.now().add(const Duration(days: 3)),
        priority: TaskPriority.medium,
        status: TaskStatus.completed,
        createdAt: DateTime.now().subtract(const Duration(days: 6)),
      ),
      TaskModel(
        id: '8',
        title: 'Performance Optimization',
        description: 'Optimize app performance by reducing load times and memory usage. Profile and identify bottlenecks.',
        dueDate: DateTime.now().add(const Duration(days: 10)),
        priority: TaskPriority.low,
        status: TaskStatus.pending,
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      ),
    ];
  }

  static List<NotificationModel> getNotifications() {
    return [
      NotificationModel(
        id: '1',
        taskId: '1',
        title: 'Task Due Soon',
        message: 'Complete Project Proposal is due in 2 days.',
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        isRead: false,
      ),
      NotificationModel(
        id: '2',
        taskId: '5',
        title: 'Overdue Task',
        message: 'Fix Bug in Login Module is past its due date.',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: false,
      ),
      NotificationModel(
        id: '3',
        taskId: '4',
        title: 'Task Completed',
        message: 'Team Meeting Preparation has been marked as completed.',
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        isRead: true,
      ),
      NotificationModel(
        id: '4',
        taskId: '2',
        title: 'Task Reminder',
        message: 'Review Code Changes is due tomorrow.',
        createdAt: DateTime.now().subtract(const Duration(hours: 8)),
        isRead: false,
      ),
      NotificationModel(
        id: '5',
        taskId: '7',
        title: 'Task Completed',
        message: 'Client Feedback Analysis has been marked as completed.',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true,
      ),
    ];
  }
}
