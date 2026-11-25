import 'package:legend_complaint_form/core/manager/app_imports.dart';

@module
abstract class AppModule {
  @lazySingleton
  SupabaseClient get supabaseClient => Supabase.instance.client;
}
