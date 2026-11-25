import 'package:legend_complaint_form/core/manager/app_imports.dart';
import 'package:web/web.dart' hide Text;

class TopHeader extends StatelessWidget {
  const TopHeader({super.key, required this.logoUrl});
  final String logoUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: AppColors.surfaceContainerLowest,
          padding: EdgeInsets.symmetric(horizontal: 48.wd, vertical: 18.hg),
          child: Row(
            children: [
              LogoTitle(logoUrl: logoUrl),
              const Spacer(),
              SizedBox(
                width: 120.wd,
                child: FittedBox(
                  fit: .scaleDown,
                  child: FilledButton.icon(
                    onPressed: () {
                      window.open(
                        "https://www.facebook.com/legendkindergarten/",
                        "_blank",
                      );
                    },
                    icon: Icon(Icons.edit_document, size: 18.rd),
                    label: Text(
                      'التقديم الآن',
                      style: TextStyle(fontSize: 16.fs),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.secondaryContainer,
                      foregroundColor: AppColors.onSurface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.rd),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          height: 3.hg,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primaryContainer,
                AppColors.secondaryContainer,
                AppColors.primaryContainer,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
