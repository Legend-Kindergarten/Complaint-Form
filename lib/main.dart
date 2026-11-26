import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations;

import 'core/manager/app_imports.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependency(InjectionEnv.dev);

  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabaseAnonKey,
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
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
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
