import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/task_model.dart';
import '../data/static_data.dart';

class TaskController extends ChangeNotifier {
  List<TaskModel> _tasks = [];
  String _searchQuery = '';
  TaskStatus? _statusFilter;
  TaskPriority? _priorityFilter;
  bool _sortByDueDate = false;
  int _selectedTabIndex = 0;

  TaskController() {
    _loadStaticData();
  }

  void _loadStaticData() {
    _tasks = StaticData.getTasks();
    notifyListeners();
  }

  List<TaskModel> get tasks => _tasks;
  String get searchQuery => _searchQuery;
  TaskStatus? get statusFilter => _statusFilter;
  TaskPriority? get priorityFilter => _priorityFilter;
  bool get sortByDueDate => _sortByDueDate;
  int get selectedTabIndex => _selectedTabIndex;

  List<TaskModel> get filteredTasks {
    List<TaskModel> result = List.from(_tasks);

    if (_searchQuery.isNotEmpty) {
      result = result.where((task) {
        return task.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            task.description.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    if (_selectedTabIndex > 0) {
      switch (_selectedTabIndex) {
        case 1:
          result = result.where((task) => task.status == TaskStatus.pending).toList();
          break;
        case 2:
          result = result.where((task) => task.status == TaskStatus.inProgress).toList();
          break;
        case 3:
          result = result.where((task) => task.status == TaskStatus.completed).toList();
          break;
      }
    }

    if (_statusFilter != null) {
      result = result.where((task) => task.status == _statusFilter).toList();
    }

    if (_priorityFilter != null) {
      result = result.where((task) => task.priority == _priorityFilter).toList();
    }

    if (_sortByDueDate) {
      result.sort((a, b) {
        if (a.dueDate == null && b.dueDate == null) return 0;
        if (a.dueDate == null) return 1;
        if (b.dueDate == null) return -1;
        return a.dueDate!.compareTo(b.dueDate!);
      });
    }

    return result;
  }

  int get pendingCount => _tasks.where((t) => t.status == TaskStatus.pending).length;
  int get inProgressCount => _tasks.where((t) => t.status == TaskStatus.inProgress).length;
  int get completedCount => _tasks.where((t) => t.status == TaskStatus.completed).length;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedTabIndex(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }

  void setStatusFilter(TaskStatus? status) {
    _statusFilter = status;
    notifyListeners();
  }

  void setPriorityFilter(TaskPriority? priority) {
    _priorityFilter = priority;
    notifyListeners();
  }

  void setSortByDueDate(bool value) {
    _sortByDueDate = value;
    notifyListeners();
  }

  void clearFilters() {
    _statusFilter = null;
    _priorityFilter = null;
    _sortByDueDate = false;
    _searchQuery = '';
    notifyListeners();
  }

  void addTask(TaskModel task) {
    final newTask = task.copyWith(id: const Uuid().v4());
    _tasks.insert(0, newTask);
    notifyListeners();
  }

  void updateTask(TaskModel updatedTask) {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask.copyWith(updatedAt: DateTime.now());
      notifyListeners();
    }
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }

  TaskModel? getTaskById(String taskId) {
    try {
      return _tasks.firstWhere((task) => task.id == taskId);
    } catch (e) {
      return null;
    }
  }
}
