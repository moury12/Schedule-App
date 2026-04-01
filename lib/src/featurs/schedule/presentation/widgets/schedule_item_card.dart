import 'package:intl/intl.dart';
import '../../../../src_export.dart';

class ScheduleItemCard extends StatelessWidget {
  final ScheduleModel schedule;
  final VoidCallback onCancel;
  final VoidCallback onDelete;

  const ScheduleItemCard({
    super.key,
    required this.schedule,
    required this.onCancel,
    required this.onDelete,
  });

  String _getNextExecutionInfo() {
    final now = DateTime.now();
    final next = schedule.scheduledTime;
    final diff = next.difference(now);

    if (diff.isNegative) return "Passed";

    final days = diff.inDays;
    final hours = diff.inHours % 24;
    final minutes = diff.inMinutes % 60;

    String timeStr = "";
    if (days > 0) timeStr += "${days}d ";
    if (hours > 0) timeStr += "${hours}h ";
    timeStr += "${minutes}m";

    final isToday = next.year == now.year &&
        next.month == now.month &&
        next.day == now.day;
    final isTomorrow = next.year == now.year &&
        next.month == now.month &&
        next.day == now.day + 1;

    String dateStr = isToday
        ? "Today"
        : isTomorrow
            ? "Tomorrow"
            : DateFormat('MMM dd').format(next);

    return "Next: $dateStr, ${DateFormat('h:mm a').format(next)} ($timeStr)";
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Emoji + App Name
          Row(
            children: [
              const Text("🕒", style: TextStyle(fontSize: 20)), // Placeholder emoji
              const SizedBox(width: 8),
              Expanded(
                child: CustomText(
                  schedule.appName,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Scheduling frequency
          CustomText(
            "Once at ${DateFormat('h:mm a').format(schedule.scheduledTime)}",
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
          const SizedBox(height: 4),

          // Next execution info
          Row(
            children: [
              const Text("⏰", style: TextStyle(fontSize: 14)),
              const SizedBox(width: 4),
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
          const SizedBox(height: 16),

          // Action Buttons
          Row(
            children: [
              _ActionButton(
                label: "Edit",
                onTap: onCancel,
                color: Colors.blue.shade700,
              ),
              const SizedBox(width: 12),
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
