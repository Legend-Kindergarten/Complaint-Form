# Legend Kindergarten Complaint Form (Flutter)

Desktop-first Flutter implementation of the supplied HTML complaint form.

## Dependencies
Add these to `pubspec.yaml` under `dependencies` (or run `flutter pub add flutter_screenutil gap google_fonts`):

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_screenutil: ^5.9.3
  gap: ^3.0.1
  google_fonts: ^6.2.1
```

## Files
- `lib/main.dart` — app entry point and `ScreenUtilInit`.
- `lib/core/app_colors.dart` — extracted design palette.
- `lib/core/sizes_extension.dart` — requested `SizesExtension`.
- `lib/features/complaints/complaint_screen.dart` — screen, reusable form components, header and footer.

## Notes
- Uses `CustomScrollView` with sliver children.
- `SizesExtension` depends on `flutter_screenutil` (`w`, `h`, `r`, `sp`).
- The submit action is currently a demo state transition. Replace the marked TODO with your API / backend call before production.
- The logo URL is copied from the supplied HTML. For production, preferably download the official logo into `assets/` and use `Image.asset`.
- Header/footer wording and sample contact details follow the supplied HTML; verify all phone numbers, addresses, certifications and email before publishing.
