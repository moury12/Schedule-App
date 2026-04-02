import 'package:hive_flutter/hive_flutter.dart';
import '../../../../src_export.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Execution History"),
        actions: [
          IconButton(
            onPressed: () => _showClearDialog(context),
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Clear History',
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<HistoryModel>(HiveBoxes.history).listenable(),
        builder: (context, Box<HistoryModel> box, _) {
          final historyList = box.values.toList().reversed.toList();

          if (historyList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history_outlined,
                    size: 64,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  CustomText(
                    "No history yet",
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: AppPadding.getPadding12(context),
            itemCount: historyList.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              return HistoryCard(history: historyList[index]);
            },
          );
        },
      ),
    );
  }

  void _showClearDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Clear History"),
        content: const Text(
          "Are you sure you want to delete all history logs?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Hive.box<HistoryModel>(HiveBoxes.history).clear();
              Navigator.pop(context);
            },
            child: const Text("Clear", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
