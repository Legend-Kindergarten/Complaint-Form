import 'package:legend_complaint_form/core/manager/app_imports.dart';

class FieldLabel extends StatelessWidget {
  const FieldLabel({
    super.key,
    required this.label,
    this.requiredField = false,
    this.helper,
  });
  final String label;
  final bool requiredField;
  final String? helper;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: label,
                style: AppStyles.textStyle(
                  fontSize: 14,
                  color: AppColors.onSurface,
                  weight: FontWeight.w600,
                ),
              ),
              if (requiredField)
                TextSpan(
                  text: ' *',
                  style: AppStyles.textStyle(
                    fontSize: 14,
                    color: AppColors.error,
                    weight: FontWeight.w700,
                  ),
                ),
            ],
          ),
        ),
      ),
      if (helper != null)
        Text(
          helper!,
          style: AppStyles.textStyle(fontSize: 11, color: AppColors.outline),
        ),
    ],
  );
}
