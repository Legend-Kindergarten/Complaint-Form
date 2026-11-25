import 'package:legend_complaint_form/core/manager/app_imports.dart';

class IdentityHeader extends StatelessWidget {
  const IdentityHeader({super.key, required this.logoUrl});
  final String logoUrl;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Container(
        width: 104.wd,
        height: 104.wd,
        padding: EdgeInsets.all(7.wd),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.secondaryContainer.withValues(alpha: .3),
            width: 5.wd,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x18001C2B),
              blurRadius: 15,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: ClipOval(
          child: Image.asset(
            logoUrl,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => const Icon(
              Icons.school,
              color: AppColors.primaryContainer,
              size: 52,
            ),
          ),
        ),
      ),
      Gap(18.hg),
      Text(
        'حضانة ليجند الأمريكية',
        style: AppStyles.textStyle(
          fontSize: 24,
          color: AppColors.primaryContainer,
          weight: FontWeight.w700,
        ),
      ),
      Gap(4.hg),
      Text(
        'Legend American Kindergarten — Cairo',
        textDirection: TextDirection.ltr,
        style: AppStyles.textStyle(
          fontSize: 13,
          color: AppColors.onSurfaceVariant,
          weight: FontWeight.w500,
        ),
      ),
      Gap(16.hg),
      Container(
        width: 64.wd,
        height: 4.hg,
        decoration: BoxDecoration(
          color: AppColors.secondaryContainer,
          borderRadius: BorderRadius.circular(4.rd),
        ),
      ),
      Gap(18.hg),
      Text(
        'نموذج تقديم شكوى أو ملاحظة',
        textAlign: TextAlign.center,
        style: AppStyles.textStyle(
          fontSize: 34,
          color: AppColors.primaryContainer,
          weight: FontWeight.w800,
        ),
      ),
      Gap(10.hg),
      ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 680.wd),
        child: Text(
          'رأيكم يهمنا، وملاحظاتكم تساعدنا على تقديم تجربة أفضل وتطوير بيئة آمنة وملهمة لأطفالنا.',
          textAlign: TextAlign.center,
          style: AppStyles.textStyle(
            fontSize: 17,
            color: AppColors.onSurfaceVariant,
            height: 1.7,
          ),
        ),
      ),
      Gap(18.hg),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 18.wd, vertical: 10.hg),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(30.rd),
        ),
        child: FittedBox(
          fit: .scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.verified_user_outlined,
                color: AppColors.secondary,
                size: 20.rd,
              ),
              Gap(8.wd),
              Text(
                'حرص وسرية تامة في التعامل مع كافة الملاحظات من قِبل الإدارة الأكاديمية',
                style: AppStyles.textStyle(
                  fontSize: 13,
                  color: AppColors.primaryContainer,
                  weight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
