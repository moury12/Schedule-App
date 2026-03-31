import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import '../../src_export.dart';

class CustomDatePicker extends StatelessWidget {
  final String? title;
  final String? hintText;
  final DateTime? value;
  final bool isRequired;
  final ValueChanged<DateTime>? onChanged;

  const CustomDatePicker({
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
      text: value != null ? DateFormat('dd MMM yyyy').format(value!) : '',
    );

    return CustomTextField(
      title: title,
      hintText: hintText ?? 'Select Date',
      isRequired: isRequired,
      readOnly: true,
      textEditingController: controller,
      suffixIcon: Icon(CupertinoIcons.calendar, color: AppColors.kTextColor),
      onTap: () async {
        final DateTime? picked = await showDatePicker(
          context: context,
          initialDate: value ?? DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime(2101),
        );
        if (picked != null && picked != value) {
          onChanged?.call(picked);
        }
      },
    );
  }
}
