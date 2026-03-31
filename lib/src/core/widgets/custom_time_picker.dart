import 'package:flutter/cupertino.dart';
import '../../src_export.dart';

class CustomTimePicker extends StatelessWidget {
  final String? title;
  final String? hintText;
  final TimeOfDay? value;
  final bool isRequired;
  final ValueChanged<TimeOfDay>? onChanged;

  const CustomTimePicker({
    super.key,
    this.title,
    this.hintText,
    this.value,
    this.isRequired = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(
      text: value != null ? value!.format(context) : '',
    );

    return CustomTextField(
      title: title,
      hintText: hintText ?? 'Select Time',
      isRequired: isRequired,
      readOnly: true,
      textEditingController: controller,
      suffixIcon: Icon(CupertinoIcons.clock, color: AppColors.kTextColor),
      onTap: () async {
        final TimeOfDay? picked = await showTimePicker(
          context: context,
          initialTime: value ?? TimeOfDay.now(),
        );
        if (picked != null && picked != value) {
          onChanged?.call(picked);
        }
      },
    );
  }
}
