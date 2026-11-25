import 'package:legend_complaint_form/core/manager/app_imports.dart';

class TextFieldBlock extends StatelessWidget {
  const TextFieldBlock({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    this.requiredField = false,
    this.keyboardType,
    this.textDirection,
    this.maxLines = 1,
    this.fullWidth = false,
    this.helper,
    this.validator,
  });
  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final bool requiredField;
  final TextInputType? keyboardType;
  final TextDirection? textDirection;
  final int maxLines;
  final bool fullWidth;
  final String? helper;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      FieldLabel(label: label, requiredField: requiredField, helper: helper),
      Gap(8.hg),
      TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        textDirection: textDirection,
        maxLines: maxLines,
        minLines: maxLines == 1 ? 1 : maxLines,
        style: AppStyles.textStyle(fontSize: 14, color: AppColors.onSurface),
        validator: validator ??
            (requiredField
                ? (value) => value == null || value.trim().isEmpty
                      ? 'هذا الحقل مطلوب'
                      : null
                : null),
        decoration: AppStyles.inputDecoration(
          hint: hint,
          icon: icon,
          multiline: maxLines > 1,
        ),
      ),
    ],
  );
}
