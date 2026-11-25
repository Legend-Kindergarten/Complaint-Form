import 'package:legend_complaint_form/core/manager/app_imports.dart';

class PageFooter extends StatelessWidget {
  const PageFooter({super.key});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    color: AppColors.primary,
    child: Column(
      children: [
        Container(height: 4.hg, color: AppColors.secondaryContainer),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 48.wd, vertical: 38.hg),
          child: Column(
            children: [
              context.isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 20.hg,
                      children: [
                        _FooterColumn(
                          title: 'حضانة ليجند الأمريكية',
                          children: const [
                            Text(
                              'صرح تعليمي تأسيسي يرعى ملكات الاستكشاف والقيادة في بيئة تربوية آمنة ومتطورة.',
                            ),
                          ],
                        ),
                        _FooterColumn(
                          title: 'ساعات العمل والاستفسار',
                          children: const [
                            Text('الأحد - الخميس: 8:00 ص - 4:00 م'),
                            Text('legend.amrican.kindergarten@gmail.com'),
                            Text('خط أولياء الأمور: 201112223009+'),
                          ],
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: _FooterColumn(
                            title: 'حضانة ليجند الأمريكية',
                            children: const [
                              Text(
                                'صرح تعليمي تأسيسي يرعى ملكات الاستكشاف والقيادة في بيئة تربوية آمنة ومتطورة.',
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: _FooterColumn(
                            title: 'ساعات العمل والاستفسار',
                            children: const [
                              Text('الأحد - الخميس: 8:00 ص - 4:00 م'),
                              Text('legend.amrican.kindergarten@gmail.com'),
                              Text('خط أولياء الأمور: 201112223009+'),
                            ],
                          ),
                        ),
                      ],
                    ),
              Gap(30.hg),
              const Divider(color: AppColors.tertiaryContainer),
              Gap(18.hg),
              Text(
                'جميع الحقوق محفوظة © حضانة ليجند الأمريكية Legend American Kindergarten',
                style: AppStyles.textStyle(
                  fontSize: 12,
                  color: AppColors.onPrimaryContainer,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _FooterColumn extends StatelessWidget {
  const _FooterColumn({required this.title, required this.children});
  final String title;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.only(end: 28.wd),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppStyles.textStyle(
            fontSize: 16,
            color: AppColors.secondaryContainer,
            weight: FontWeight.w700,
          ),
        ),
        Gap(14.hg),
        ...children.map(
          (child) => Padding(
            padding: EdgeInsets.only(bottom: 10.hg),
            child: DefaultTextStyle(
              style: AppStyles.textStyle(
                fontSize: 13,
                color: AppColors.onPrimaryContainer,
                height: 1.6,
              ),
              child: child,
            ),
          ),
        ),
      ],
    ),
  );
}
