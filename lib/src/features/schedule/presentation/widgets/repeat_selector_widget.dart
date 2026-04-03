import '../../../../src_export.dart';

class RepeatSelectorWidget extends StatelessWidget {
  final RepeatType selected;
  final ValueChanged<RepeatType> onChanged;

  const RepeatSelectorWidget({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  String _label(RepeatType type) => switch (type) {
    RepeatType.once => 'Once',
    RepeatType.daily => 'Daily',
    RepeatType.weekdays => 'Weekdays',
    RepeatType.weekends => 'Weekends',
    RepeatType.custom => 'Custom',
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText('Repeat', fontWeight: FontWeight.bold),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: RepeatType.values.map((type) {
            final isSelected = selected == type;
            return ChoiceChip(
              label: Text(_label(type)),
              selected: isSelected,
              onSelected: (_) => onChanged(type),
            );
          }).toList(),
        ),
      ],
    );
  }
}
