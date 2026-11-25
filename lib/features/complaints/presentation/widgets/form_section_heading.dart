import 'package:legend_complaint_form/core/manager/app_imports.dart';

class FormSectionHeading extends StatelessWidget {
  const FormSectionHeading({
    super.key,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.icon,
  });
  final String number;
  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(18.wd),
    decoration: BoxDecoration(
      color: AppColors.surfaceContainerLow.withValues(alpha: .8),
      borderRadius: BorderRadius.circular(12.rd),
    ),
    child: Row(
      children: [
        Container(
          width: 40.wd,
          height: 40.wd,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primaryContainer,
            borderRadius: BorderRadius.circular(9.rd),
          ),
          child: Text(
            number,
            style: AppStyles.textStyle(
              fontSize: 19,
              color: AppColors.onPrimary,
              weight: FontWeight.w700,
            ),
          ),
        ),
        Gap(14.wd),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppStyles.textStyle(
                  fontSize: 18,
                  color: AppColors.primaryContainer,
                  weight: FontWeight.w700,
                ),
              ),
              Gap(4.hg),
              Text(
                subtitle,
                style: AppStyles.textStyle(
                  fontSize: 13,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        Gap(18.wd),
        Icon(icon, size: 30.rd, color: AppColors.outlineVariant),
      ],
    ),
  );
}
