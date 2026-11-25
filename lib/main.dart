import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legend_complaint_form/core/manager/app_imports.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependency(InjectionEnv.dev);

  await Supabase.initialize(
    url: 'https://axxwglbnwtgbqsydisgp.supabase.co',
    publishableKey: 'sb_publishable_afVbaR4DLsIGqCDjgQK8Cw_nSzt7hg1',
  );

  runApp(
    BlocProvider(
      create: (context) => getIt<ComplaintCubit>(),
      child: const LegendComplaintsApp(),
    ),
  );
}

class LegendComplaintsApp extends StatelessWidget {
  const LegendComplaintsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1440, 1024),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        locale: Locale("ar"),
        localizationsDelegates: [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [Locale("en"), Locale("ar")],
        debugShowCheckedModeBanner: false,
        title: 'Legend Kindergarten | Complaints',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primaryContainer,
            primary: AppColors.primaryContainer,
            secondary: AppColors.secondaryContainer,
            surface: AppColors.surface,
            error: AppColors.error,
          ),
          fontFamily: "IBMPlexSansArabic",
        ),
        home: child,
      ),
      child: const ComplaintScreen(),
    );
  }
}
