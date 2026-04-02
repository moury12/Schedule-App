import '../../../../src_export.dart';

Widget buildEmptyState() {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.calendar_today_outlined,
          size: 64,
          color: Colors.grey.withValues(alpha: 0.5),
        ),
        const SizedBox(height: 16),
        const CustomText(
          'No active schedules found',
          fontSize: 18,
          color: Colors.grey,
        ),
        const SizedBox(height: 8),
        const CustomText(
          'Tap the + button to create one',
          fontSize: 14,
          color: Colors.grey,
        ),
      ],
    ),
  );
}
