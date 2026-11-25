import 'package:dartz/dartz.dart';
import 'package:legend_complaint_form/core/manager/app_imports.dart';

@lazySingleton
class ComplaintRepo {
  final SupabaseClient supabase;

  ComplaintRepo(this.supabase);

  Future<Either<Failure, Unit>> submitComplaint(
    ComplaintModel complaint,
  ) async {
    try {
      await supabase.from('complaints').insert(complaint.toSubmissionJson());

      return Right(unit);
    } catch (e) {
      return Left(
        Failure(
          "عذرًا، لم نتمكن من إرسال طلبك. يُرجى المحاولة مرة أخرى بعد قليل.",
        ),
      );
    }
  }
}
