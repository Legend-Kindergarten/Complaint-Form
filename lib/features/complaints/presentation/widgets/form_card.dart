import 'package:legend_complaint_form/core/manager/app_imports.dart';

class FormCard extends StatefulWidget {
  const FormCard({super.key});

  @override
  State<FormCard> createState() => _FormCardState();
}

class _FormCardState extends State<FormCard> with FormMixin {
  void _submitForm(ComplaintState state) {
    if (!formKey.currentState!.validate() || state is! ComplaintLoaded) return;

    context.read<ComplaintCubit>().submitComplaint(
      ComplaintModel(
        parentName: parentNameController.text,
        parentPhone: phoneController.text,
        childName: childNameController.text,
        classroom: state.classroom ?? "",
        complaintType: state.complaintType ?? "",
        complaintDetails: detailsController.text,
        desiredAction: desiredActionController.text,
        additionalNotes: additionalNotesController.text,
        calledBefore: state.calledBefore,
        incidentDate: state.incidentDate,
        contactPreference: state.contactPreference,
      ),
    );
  }

  Future<void> _pickDate(DateTime? incidentDate) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: incidentDate ?? DateTime.now(),
      firstDate: DateTime(2026),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.primaryContainer,
            secondary: AppColors.secondaryContainer,
          ),
        ),
        child: child!,
      ),
    );

    if (!mounted || selected == null) return;

    context.read<ComplaintCubit>().updateComplaintAttributes(
      incidentDate: () => selected,
    );
  }

  void _resetForm() {
    formKey.currentState?.reset();

    parentNameController.clear();
    phoneController.clear();
    childNameController.clear();
    detailsController.clear();
    desiredActionController.clear();
    additionalNotesController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(40.wd),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20.rd),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14003249),
            blurRadius: 28,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: BlocConsumer<ComplaintCubit, ComplaintState>(
        listener: (context, state) {
          if (state is ComplaintSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.success,
                behavior: .floating,
                showCloseIcon: true,
              ),
            );
            _resetForm();
          }
          if (state is ComplaintError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
                behavior: .floating,
                showCloseIcon: true,
              ),
            );
          }
        },
        buildWhen: (previous, current) {
          return current is ComplaintLoaded;
        },
        builder: (context, state) {
          if (state is ComplaintLoaded) {
            return Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FormSectionHeading(
                    number: '١',
                    title: 'بيانات ولي الأمر والطفل',
                    subtitle:
                        'يرجى تسجيل البيانات الأساسية للمتابعة المباشرة والتحقق الإداري',
                    icon: Icons.family_restroom_rounded,
                  ),
                  Gap(24.hg),
                  TwoColumnFields(
                    children: [
                      TextFieldBlock(
                        label: 'اسم ولي الأمر بالكامل',
                        hint: 'أدخل اسم ولي الأمر ثلاثياً أو رباعياً',
                        icon: Icons.person_outline_rounded,
                        controller: parentNameController,
                        requiredField: true,
                        fullWidth: context.isMobile,
                      ),
                      TextFieldBlock(
                        label: 'رقم الهاتف للتواصل',
                        hint: '01X XXXX XXXX',
                        icon: Icons.phone_iphone_rounded,
                        controller: phoneController,
                        requiredField: true,
                        keyboardType: TextInputType.phone,
                        textDirection: TextDirection.ltr,
                        helper: '+20 Egypt',
                        fullWidth: context.isMobile,
                        validator: (value) {
                          final phone = value?.trim() ?? '';
                          if (phone.isEmpty) return 'هذا الحقل مطلوب';
                          final digits = phone.replaceAll(RegExp(r'[\s\-]'), '');
                          final egyptian = RegExp(
                            r'^(\+?20|0)?1[0125]\d{8}$',
                          );
                          if (!egyptian.hasMatch(digits)) {
                            return 'يرجى إدخال رقم هاتف مصري صحيح';
                          }
                          return null;
                        },
                      ),
                      TextFieldBlock(
                        label: 'اسم الطفل',
                        hint: 'اسم الطفل المسجل بالحضانة',
                        icon: Icons.child_care_rounded,
                        controller: childNameController,
                        requiredField: true,
                        helper: 'حسب السجل المدرسي',
                        fullWidth: context.isMobile,
                      ),
                      DropdownField<String>(
                        fullWidth: context.isMobile,
                        label: 'الفصل أو المرحلة الدراسية',
                        hint: 'اختر الفصل المسجل به الطفل...',
                        icon: Icons.meeting_room_outlined,
                        value: state.classroom,
                        requiredField: true,
                        items: const [
                          DropdownMenuItem(
                            value: 'baby class',
                            child: Text('Baby Class'),
                          ),
                          DropdownMenuItem(value: 'pre', child: Text('Pre')),
                          DropdownMenuItem(
                            value: 'toddler',
                            child: Text('Toddler'),
                          ),
                          DropdownMenuItem(value: 'kg1', child: Text('KG 1')),
                          DropdownMenuItem(value: 'kg2', child: Text('KG 2')),
                        ],
                        onChanged: (value) => context
                            .read<ComplaintCubit>()
                            .updateComplaintAttributes(classroom: () => value),
                      ),
                    ],
                  ),
                  SectionDivider(),
                  FormSectionHeading(
                    number: '٢',
                    title: 'تفاصيل الشكوى والملاحظة',
                    subtitle:
                        'توضيح ملابسات الموقف أو الملاحظة لمساعدتنا في المعالجة والتطوير المستمر',
                    icon: Icons.edit_note_rounded,
                  ),
                  Gap(24.hg),
                  TwoColumnFields(
                    children: [
                      DropdownField<String>(
                        fullWidth: context.isMobile,
                        label: 'ما نوع الشكوى؟',
                        hint: 'اختر نوع الشكوى...',
                        icon: Icons.category_outlined,
                        value: state.complaintType,
                        requiredField: true,
                        items: const [
                          DropdownMenuItem(
                            value: 'care',
                            child: Text('التعامل مع الطفل أو الرعاية'),
                          ),
                          DropdownMenuItem(
                            value: 'educational',
                            child: Text('المعلمات والأنشطة التعليمية'),
                          ),
                          DropdownMenuItem(
                            value: 'safety',
                            child: Text('النظافة والصحة والسلامة'),
                          ),
                          DropdownMenuItem(
                            value: 'administration',
                            child: Text('التواصل مع الإدارة'),
                          ),
                          DropdownMenuItem(
                            value: 'transportation',
                            child: Text('المواصلات'),
                          ),
                          DropdownMenuItem(
                            value: 'nutrition',
                            child: Text('الوجبات والتغذية'),
                          ),
                          DropdownMenuItem(
                            value: 'procedures',
                            child: Text('المصروفات أو الإجراءات الإدارية'),
                          ),
                          DropdownMenuItem(
                            value: 'activities',
                            child: Text('الفعاليات والخدمات'),
                          ),
                          DropdownMenuItem(
                            value: 'other',
                            child: Text('شكوى أخرى'),
                          ),
                        ],
                        onChanged: (value) {
                          context
                              .read<ComplaintCubit>()
                              .updateComplaintAttributes(
                                complaintType: () => value,
                              );
                        },
                      ),
                      DateField(
                        label: 'متى حدث الموقف موضوع الشكوى؟',
                        value: state.incidentDate,
                        onTap: () => _pickDate(state.incidentDate),
                        fullWidth: context.isMobile,
                      ),
                      TextFieldBlock(
                        label: 'تفاصيل الشكوى أو الملاحظة بالتفصيل',
                        hint:
                            'يرجى كتابة تفاصيل الملاحظة أو الموقف بوضوح مع ذكر أي أسماء أو ظروف زمنية لمساعدتنا في المراجعة واتخاذ اللازم...',
                        icon: Icons.description_outlined,
                        controller: detailsController,
                        requiredField: true,
                        maxLines: 5,
                        fullWidth: true,
                      ),
                      DropdownField<String>(
                        label: 'وسيلة التواصل المفضلة للمتابعة',
                        hint: 'اختر وسيلة التواصل',
                        icon: Icons.contact_support_outlined,
                        value: state.contactPreference,
                        items: const [
                          DropdownMenuItem(
                            value: 'call',
                            child: Text('اتصال هاتفي مباشر'),
                          ),
                          DropdownMenuItem(
                            value: 'message',
                            child: Text('رسالة واتساب رسمية'),
                          ),
                          DropdownMenuItem(
                            value: 'meeting',
                            child: Text('طلب مقابلة شخصية بالإدارة'),
                          ),
                          DropdownMenuItem(
                            value: 'none',
                            child: Text('لا توجد أفضلية (وفق ما تراه الإدارة)'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value == null) return;

                          context
                              .read<ComplaintCubit>()
                              .updateComplaintAttributes(
                                contactPreference: value,
                              );
                        },
                        fullWidth: context.isMobile,
                      ),
                      DropdownField<bool>(
                        label: "هل سبق التواصل مع الإدارة بخصوص هذه المشكلة؟",
                        hint: 'اختر وسيلة التواصل',
                        icon: Icons.contact_support_outlined,
                        value: state.calledBefore,
                        items: const [
                          DropdownMenuItem(value: true, child: Text("نعم")),
                          DropdownMenuItem(value: false, child: Text("لا")),
                        ],
                        onChanged: (value) {
                          context
                              .read<ComplaintCubit>()
                              .updateComplaintAttributes(calledBefore: value);
                        },
                        fullWidth: context.isMobile,
                      ),
                      TextFieldBlock(
                        label: 'ما الإجراء الذي تتمنى أن تتخذه الإدارة؟',
                        hint: 'شاركنا الحل أو الإجراء الذي تتوقعه من الإدارة…',
                        icon: Icons.task_alt_rounded,
                        maxLines: 3,
                        fullWidth: true,
                        controller: desiredActionController,
                      ),
                      TextFieldBlock(
                        label: 'معلومات أو تفاصيل إضافية',
                        hint:
                            'أي ملاحظات سابقة ذات صلة، أو أوقات محددة يناسبكم فيها تلقي الاتصال الهاتفي...',
                        icon: Icons.notes_rounded,
                        controller: additionalNotesController,
                        maxLines: 3,
                        fullWidth: true,
                      ),
                    ],
                  ),
                  Gap(28.hg),
                  const PrivacyNotice(),
                  Gap(28.hg),
                  Center(
                    child: Column(
                      children: [
                        SizedBox(
                          height: 56.hg,
                          child: BlocBuilder<ComplaintCubit, ComplaintState>(
                            builder: (context, state) {
                              final isSubmitting = state is ComplaintLoading;

                              return FilledButton.icon(
                                onPressed: isSubmitting
                                    ? null
                                    : () => _submitForm(state),
                                icon: isSubmitting
                                    ? SizedBox(
                                        width: 20.wd,
                                        height: 20.wd,
                                        child: const CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: AppColors.onPrimary,
                                        ),
                                      )
                                    : const Icon(Icons.send_rounded),
                                label: Text(
                                  isSubmitting
                                      ? 'جاري الإرسال...'
                                      : 'إرسال الشكوى رسمياً',
                                ),
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.primaryContainer,
                                  foregroundColor: AppColors.onPrimary,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 36.wd,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.rd),
                                  ),
                                  textStyle: AppStyles.textStyle(
                                    fontSize: 16,
                                    weight: FontWeight.w700,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        Gap(16.hg),
                        Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(
                                text:
                                    'يتم مراجعة الطلب والرد الرسمي من الإدارة خلال مدة أقصاها ',
                              ),
                              TextSpan(
                                text: '٢٤ إلى ٤٨ ساعة عمل',
                                style: AppStyles.textStyle(
                                  color: AppColors.primaryContainer,
                                  weight: FontWeight.w700,
                                ),
                              ),
                              const TextSpan(text: '.'),
                            ],
                          ),
                          style: AppStyles.textStyle(
                            color: AppColors.onSurfaceVariant,
                            fontSize: 13,
                          ),
                          textAlign: .center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return SizedBox.shrink();
        },
      ),
    );
  }
}
