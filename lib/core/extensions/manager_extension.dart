import 'package:legend_complaint_form/core/manager/app_imports.dart';

extension ManagerExtension on BuildContext {
  S get s => S.of(this);

  bool get isMobile => MediaQuery.of(this).size.width < 600;
}
