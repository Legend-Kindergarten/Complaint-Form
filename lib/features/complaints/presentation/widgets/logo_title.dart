import 'package:legend_complaint_form/core/manager/app_imports.dart';

class LogoTitle extends StatelessWidget {
  const LogoTitle({super.key, required this.logoUrl});
  final String logoUrl;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Image.asset(
        logoUrl,
        width: 48.wd,
        height: 42.hg,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => const Icon(
          Icons.school_rounded,
          size: 40,
          color: AppColors.primaryContainer,
        ),
      ),
      Gap(12.wd),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.s.legendAmericanKindergarten,
            style: AppStyles.textStyle(
              fontSize: 17,
              color: AppColors.primaryContainer,
              weight: FontWeight.w700,
            ),
          ),
          Text(
            'Legend American Kindergarten',
            textDirection: TextDirection.ltr,
            style: AppStyles.textStyle(
              fontSize: 11,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    ],
  );
}
