import 'package:flutter_screenutil/flutter_screenutil.dart';

extension SizesExtension on num {
  double get wd => w.clamp(toDouble() * 0.7, toDouble());

  double get hg => h.clamp(toDouble() * 0.7, toDouble());

  double get rd => r.clamp(toDouble() * 0.8, toDouble());

  double get fs => sp.clamp(toDouble() * 0.65, toDouble());
}
