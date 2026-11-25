import 'package:legend_complaint_form/core/manager/app_imports.dart';

class TwoColumnFields extends StatelessWidget {
  const TwoColumnFields({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final fieldWidth = (constraints.maxWidth - 24.wd) / 2;
        return Wrap(
          spacing: 24.wd,
          runSpacing: 22.hg,
          children: children.map((child) {
            final fullWidth =
                (child is TextFieldBlock && child.fullWidth) ||
                (child is DropdownField && child.fullWidth) ||
                (child is DateField && child.fullWidth);
            return SizedBox(
              width: fullWidth ? constraints.maxWidth : fieldWidth,
              child: child,
            );
          }).toList(),
        );
      },
    );
  }
}
