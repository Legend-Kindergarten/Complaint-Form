import 'package:legend_complaint_form/core/manager/app_imports.dart';

class AppStyles {
  AppStyles._();

  static InputDecoration inputDecoration({
    String? hint,
    IconData? icon,
    bool multiline = false,
  }) => InputDecoration(
    hintText: hint,
    hintMaxLines: 3,
    hintStyle: textStyle(
      fontSize: 13,
      color: AppColors.outline.withValues(alpha: .8),
    ),
    prefixIcon: icon == null
        ? null
        : Icon(icon, size: 20.rd, color: AppColors.outline),
    filled: true,
    fillColor: AppColors.surfaceContainerLow,
    contentPadding: EdgeInsets.symmetric(
      horizontal: 14.wd,
      vertical: multiline ? 16.hg : 14.hg,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9.rd),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9.rd),
      borderSide: const BorderSide(color: Colors.transparent),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9.rd),
      borderSide: const BorderSide(
        color: AppColors.primaryContainer,
        width: 1.5,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9.rd),
      borderSide: const BorderSide(color: AppColors.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9.rd),
      borderSide: const BorderSide(color: AppColors.error, width: 1.5),
    ),
  );

  static TextStyle textStyle({
    int fontSize = 14,
    Color color = AppColors.onSurface,
    FontWeight weight = FontWeight.w400,
    double height = 1.4,
  }) => TextStyle(
    fontFamily: "IBMPlexSansArabic",
    fontSize: fontSize.fs.clamp(fontSize * 0.65, fontSize).toDouble(),
    color: color,
    fontWeight: weight,
    height: height,
  );
}
