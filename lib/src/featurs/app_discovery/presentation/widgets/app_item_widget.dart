import '../../../../src_export.dart';

class AppItemWidget extends StatelessWidget {
  const AppItemWidget({super.key, required this.app});

  final AppInfo app;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: app.icon != null
          ? Image.memory(app.icon!, width: 40, height: 40)
          : const Icon(Icons.apps, size: 40),
      title: Text(app.name, style: Theme.of(context).textTheme.titleMedium),
      subtitle: Text(
        app.packageName,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.kTextColor.withValues(alpha: 0.6),
        ),
      ),
      onTap: () {
        context.push(RoutesPath.scheduleCreationPath, extra: app);
        // TODO: Handle app selection
      },
    );
  }
}
