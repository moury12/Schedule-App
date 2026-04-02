import 'package:intl/intl.dart';
import '../../../../src_export.dart';

class HistoryCard extends StatelessWidget {
  final HistoryModel history;

  const HistoryCard({
    super.key,
    required this.history,
  });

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
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: CustomText(
                  history.appName,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: history.wasSuccessful
                      ? AppColors.kGreenColor.withValues(alpha: 0.1)
                      : AppColors.kRedColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: CustomText(
                  history.wasSuccessful ? 'Success' : 'Failed',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: history.wasSuccessful
                      ? AppColors.kGreenColor
                      : AppColors.kRedColor,
                ),
              ),
            ],
          ),
          
          CustomText(
            "Executed: ${DateFormat('MMM dd, h:mm a').format(history.executedAt)}",
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
          
          CustomText(
            "Scheduled for: ${DateFormat('h:mm a').format(history.scheduledTime)}",
            fontSize: 13,
            color: Colors.grey.shade500,
          ),
          
          if (history.note.isNotEmpty) ...[
            Row(
              spacing: 6,
              children: [
                Icon(
                  history.wasSuccessful ? Icons.check_circle_outline : Icons.error_outline,
                  size: 14,
                  color: history.wasSuccessful ? AppColors.kGreenColor : AppColors.kRedColor,
                ),
                
                Expanded(
                  child: CustomText(
                    history.note,
                    fontSize: 13,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
