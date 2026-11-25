import 'package:legend_complaint_form/core/manager/app_imports.dart';

class SectionDivider extends StatelessWidget {
  const SectionDivider({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: 30.hg),
    child: const Divider(color: AppColors.surfaceContainerHigh, height: 1),
  );
}
