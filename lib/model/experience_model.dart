import 'package:ariadesta/shared/translations.dart';

class ExperienceModel {
  String label;
  String date;
  String jobs;
  String description;
  List<String> listPoin;

  ExperienceModel({
    required this.label,
    required this.date,
    required this.jobs,
    required this.description,
    required this.listPoin,
  });

  static List<ExperienceModel> getListModel(String locale) {
    return [
      ExperienceModel(
        label: 'PT Andalan Solusi Cemerlang',
        date: 'Oct 2022 ~ Jan 2023',
        jobs: AppTranslations.ofLocale(locale, 'exp_0_jobs'),
        description: '',
        listPoin: [
          AppTranslations.ofLocale(locale, 'exp_0_p_0'),
          AppTranslations.ofLocale(locale, 'exp_0_p_1'),
          AppTranslations.ofLocale(locale, 'exp_0_p_2'),
          AppTranslations.ofLocale(locale, 'exp_0_p_3'),
        ],
      ),
      ExperienceModel(
        label: 'RS Citra Husada Jember',
        date: 'Jan 2022 ~ Aug 2022',
        jobs: AppTranslations.ofLocale(locale, 'exp_1_jobs'),
        description: '',
        listPoin: [
          AppTranslations.ofLocale(locale, 'exp_1_p_0'),
          AppTranslations.ofLocale(locale, 'exp_1_p_1'),
          AppTranslations.ofLocale(locale, 'exp_1_p_2'),
          AppTranslations.ofLocale(locale, 'exp_1_p_3'),
          AppTranslations.ofLocale(locale, 'exp_1_p_4'),
        ],
      ),
    ];
  }
}
