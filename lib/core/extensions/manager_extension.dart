import '../manager/app_imports.dart';

extension ManagerExtension on BuildContext {
  bool get isMobile => MediaQuery.of(this).size.width < 600;
}
