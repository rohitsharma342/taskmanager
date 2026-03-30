import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../models/task_model.dart';

class StatusSelector extends StatelessWidget {
  final TaskStatus selectedStatus;
  final Function(TaskStatus) onChanged;

  const StatusSelector({
    super.key,
    required this.selectedStatus,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Status',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildStatusOption(
                context,
                TaskStatus.pending,
                'Pending',
                AppTheme.warningColor,
                Icons.schedule_rounded,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatusOption(
                context,
                TaskStatus.inProgress,
                'In Progress',
                AppTheme.primaryColor,
                Icons.trending_up_rounded,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatusOption(
                context,
                TaskStatus.completed,
                'Completed',
                AppTheme.successColor,
                Icons.check_circle_rounded,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusOption(
    BuildContext context,
    TaskStatus status,
    String label,
    Color color,
    IconData icon,
  ) {
    final isSelected = selectedStatus == status;

    return GestureDetector(
      onTap: () => onChanged(status),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected ? color : color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                size: 20,
                color: isSelected ? Colors.white : color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? color : AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
