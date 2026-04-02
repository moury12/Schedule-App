// history_page.dart

import '../../../../src_export.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HistoryBloc>()..add(LoadHistory()),
      child: Scaffold(
        body: BlocConsumer<HistoryBloc, HistoryState>(
          listener: (context, state) {
            if (state is HistoryError) {
              AppSnackBar.showError(context, state.message);
            }
          },
          builder: (context, state) {
            if (state is HistoryLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            final historyList = switch (state) {
              HistoryLoaded() => state.schedules,
              HistoryError() => state.previousHistory,
              _ => <HistoryModel>[],
            };

            return RefreshIndicator(
              onRefresh: () => _onRefresh(context),
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  // ── SliverAppBar ──────────────────
                  SliverAppBar(
                    title: const Text('Execution History'),
                    floating: true, // scroll up করলে দেখাবে
                    snap: true, // floating এর সাথে snap করবে
                    actions: [
                      IconButton(
                        onPressed: historyList.isEmpty
                            ? null // list empty হলে button disable
                            : () => _showClearDialog(context),
                        icon: const Icon(Icons.delete_outline),
                        tooltip: 'Clear History',
                      ),
                    ],
                  ),

                  // ── Empty State ───────────────────
                  if (historyList.isEmpty)
                    SliverFillRemaining(
                      // SliverFillRemaining মানে বাকি সব জায়গা নেবে
                      hasScrollBody: false,
                      child: Center(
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
                              'No history yet',
                              fontSize: 16,
                              color: Colors.grey.shade600,
                            ),
                            const SizedBox(height: 8),
                            CustomText(
                              'Pull down to refresh',
                              fontSize: 13,
                              color: Colors.grey.shade400,
                            ),
                          ],
                        ),
                      ),
                    )
                  else ...[
                    // ── Item Count Header ─────────────
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                      sliver: SliverToBoxAdapter(
                        child: CustomText(
                          '${historyList.length} execution records',
                          fontSize: 13,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ),

                    // ── History List ──────────────────
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      sliver: SliverList.separated(
                        itemCount: historyList.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          return HistoryCard(history: historyList[index]);
                        },
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // ── Refresh ────────────────────────────────────────
  Future<void> _onRefresh(BuildContext context) async {
    context.read<HistoryBloc>().add(LoadHistory());

    await context.read<HistoryBloc>().stream.firstWhere(
      (state) => state is HistoryLoaded || state is HistoryError,
    );
  }

  // ── Clear Dialog ───────────────────────────────────
  void _showClearDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear History'),
        content: const Text(
          'Are you sure you want to delete all history logs?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<HistoryBloc>().add(ClearHistory());
            },
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
