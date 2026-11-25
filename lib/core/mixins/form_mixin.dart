import 'package:legend_complaint_form/core/manager/app_imports.dart';

mixin FormMixin<T extends StatefulWidget> on State<T> {
  final formKey = GlobalKey<FormState>();
  final parentNameController = TextEditingController();
  final phoneController = TextEditingController();
  final childNameController = TextEditingController();
  final detailsController = TextEditingController();
  final desiredActionController = TextEditingController();
  final additionalNotesController = TextEditingController();

  @override
  void dispose() {
    parentNameController.dispose();
    phoneController.dispose();
    childNameController.dispose();
    detailsController.dispose();
    desiredActionController.dispose();
    additionalNotesController.dispose();
    super.dispose();
  }
}
