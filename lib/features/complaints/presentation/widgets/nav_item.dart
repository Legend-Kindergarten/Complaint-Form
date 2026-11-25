import 'package:legend_complaint_form/core/manager/app_imports.dart';

class NavItem extends StatelessWidget {
  const NavItem(this.label, {super.key, this.active = false});
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 4.wd, vertical: 2.hg),
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 12.wd, vertical: 11.hg),
      decoration: BoxDecoration(
        color: active ? AppColors.primaryContainer : Colors.transparent,
        borderRadius: BorderRadius.circular(8.rd),
      ),
      child: Text(
        label,
        style: AppStyles.textStyle(
          fontSize: 12,
          color: active ? AppColors.onPrimary : AppColors.onSurfaceVariant,
          weight: active ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    ),
  );
}
