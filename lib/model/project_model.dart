import 'package:ariadesta/shared/translations.dart';

class ProjectModel {
  String label;
  List image;
  String app;
  String url;
  List<String> listPoin;

  ProjectModel({
    required this.label,
    required this.image,
    required this.app,
    required this.url,
    required this.listPoin,
  });

  static List<ProjectModel> getListModel(String locale) {
    return [
      ProjectModel(
        label: 'PT Andalan Solusi Cemerlang',
        image: ['img_a1_d.jpg', 'img_pa_l.jpg'],
        app: 'Absensiku',
        url:
            'https://play.google.com/store/apps/details?id=com.asc.absensiku',
        listPoin: [
          AppTranslations.ofLocale(locale, 'proj_0_p_0'),
          AppTranslations.ofLocale(locale, 'proj_0_p_1'),
          AppTranslations.ofLocale(locale, 'proj_0_p_2'),
        ],
      ),
      ProjectModel(
        label: 'PT Andalan Solusi Cemerlang',
        image: ['img_p2_d.jpg', 'img_p2_l.jpg'],
        app: 'Propertiku',
        url:
            'https://play.google.com/store/apps/details?id=com.asc.pr0pertiku',
        listPoin: [
          AppTranslations.ofLocale(locale, 'proj_1_p_0'),
          AppTranslations.ofLocale(locale, 'proj_1_p_1'),
        ],
      ),
      ProjectModel(
        label: 'PT Andalan Solusi Cemerlang',
        image: ['img_p1_d.jpg', 'img_p1_l.jpg'],
        app: 'Propertiku Bank',
        url:
            'https://play.google.com/store/apps/details?id=com.asc.propertiku',
        listPoin: [
          AppTranslations.ofLocale(locale, 'proj_2_p_0'),
          AppTranslations.ofLocale(locale, 'proj_2_p_1'),
        ],
      ),
      ProjectModel(
        label: 'RS Citra Husada Jember',
        image: ['img_rs2.jpg', 'img_rs1.jpg'],
        app: 'Medkit Admin',
        url: 'https://github.com/AriaDesta2083/admin_medkit',
        listPoin: [
          AppTranslations.ofLocale(locale, 'proj_3_p_0'),
          AppTranslations.ofLocale(locale, 'proj_3_p_1'),
          AppTranslations.ofLocale(locale, 'proj_3_p_2'),
        ],
      ),
      ProjectModel(
        label: 'RS Citra Husada Jember',
        image: ['img_rs1.jpg', 'img_rs2.jpg'],
        app: 'Medkit',
        url: 'https://github.com/AriaDesta2083/medkit_app',
        listPoin: [
          AppTranslations.ofLocale(locale, 'proj_4_p_0'),
          AppTranslations.ofLocale(locale, 'proj_4_p_1'),
        ],
      ),
    ];
  }
}
