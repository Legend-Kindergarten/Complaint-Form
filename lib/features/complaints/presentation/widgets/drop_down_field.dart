import 'package:legend_complaint_form/core/manager/app_imports.dart';

class DropdownField<T> extends StatelessWidget {
  const DropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.value,
    required this.items,
    required this.onChanged,
    this.requiredField = false,  this.fullWidth = false,
  });
  final String label;
  final String hint;
  final IconData icon;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;
  final bool requiredField;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      FieldLabel(label: label, requiredField: requiredField),
      Gap(8.hg),
      DropdownButtonFormField<T>(
        initialValue: value,
        isExpanded: true,
        items: items,
        onChanged: onChanged,
        validator: requiredField
            ? (selected) => selected == null ? 'يرجى الاختيار' : null
            : null,
        icon: const Icon(Icons.expand_more_rounded, color: AppColors.outline),
        style: AppStyles.textStyle(fontSize: 14, color: AppColors.onSurface),
        decoration: AppStyles.inputDecoration(hint: hint, icon: icon),
      ),
    ],
  );
}
