import 'package:intl/intl.dart';
import '../../../../src_export.dart';

class ScheduleItemCard extends StatelessWidget {
  final ScheduleModel schedule;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ScheduleItemCard({
    super.key,
    required this.schedule,
    required this.onEdit,
    required this.onDelete,
  });

  String _getNextExecutionInfo() {
    final now = DateTime.now();
    final next = schedule.scheduledTime;
    final diff = next.difference(now);

    if (diff.isNegative) return 'Passed';

    final days = diff.inDays;
    final hours = diff.inHours % 24;
    final minutes = diff.inMinutes % 60;

    final parts = <String>[];
    if (days > 0) parts.add('${days}d');
    if (hours > 0) parts.add('${hours}h');
    parts.add('${minutes}m');

    final tomorrow = now.add(const Duration(days: 1));

    final isToday =
        next.year == now.year && next.month == now.month && next.day == now.day;

    // ✅ isTomorrow সঠিকভাবে check করো
    final isTomorrow =
        next.year == tomorrow.year &&
        next.month == tomorrow.month &&
        next.day == tomorrow.day;

    final dateStr = isToday
        ? 'Today'
        : isTomorrow
        ? 'Tomorrow'
        : DateFormat('MMM dd').format(next);

    return 'Next: $dateStr, ${DateFormat('h:mm a').format(next)} (${parts.join(' ')})';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: Column(
        spacing: 6,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Emoji + App Name
          Row(
            spacing: 6,
            children: [
              const Text(
                '📱',
                style: TextStyle(fontSize: 20),
              ), // Placeholder emoji

              Expanded(
                child: CustomText(
                  schedule.appName,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          // Scheduling frequency
          CustomText(
            "${schedule.repeatType.name} at ${DateFormat('h:mm a').format(schedule.scheduledTime)}",
            fontSize: 14,
            color: Colors.grey.shade600,
          ),

          // Next execution info
          Row(
            spacing: 6,
            children: [
              const Text("⏰", style: TextStyle(fontSize: 14)),

              Expanded(
                child: CustomText(
                  _getNextExecutionInfo(),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade800,
                ),
              ),
            ],
          ),
          if (schedule.label.isNotEmpty) ...[
            Row(
              spacing: 6,
              children: [
                const Text('📝', style: TextStyle(fontSize: 14)),

                Expanded(
                  child: CustomText(
                    schedule.label,
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ],

          // Action Buttons
          Row(
            spacing: 6,
            children: [
              _ActionButton(
                label: "Edit",
                onTap: onEdit,
                color: Colors.blue.shade700,
              ),

              _ActionButton(
                label: "Delete",
                onTap: onDelete,
                color: Colors.red.shade700,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _ActionButton({
    required this.label,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: color.withValues(alpha: 0.5)),
          borderRadius: BorderRadius.circular(6),
        ),
        child: CustomText(
          label,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
