import 'package:ariadesta/shared/translations.dart';

class SkillModel {
  String label;
  String imgUrl;
  String description;

  SkillModel({
    required this.label,
    required this.imgUrl,
    this.description = '',
  });

  static List<SkillModel> getListModel(String locale) {
    return [
      SkillModel(label: 'Flutter', imgUrl: 'ic_flutter.webp', description: AppTranslations.ofLocale(locale, 'skill_flutter_desc')),
      SkillModel(label: 'Dart', imgUrl: 'ic_dart.webp', description: AppTranslations.ofLocale(locale, 'skill_dart_desc')),
      SkillModel(label: 'Firebase', imgUrl: 'ic_firebase.webp', description: AppTranslations.ofLocale(locale, 'skill_firebase_desc')),
      SkillModel(label: 'Laravel', imgUrl: 'ic_laravel.webp', description: AppTranslations.ofLocale(locale, 'skill_laravel_desc')),
      SkillModel(label: 'PHP', imgUrl: 'ic_php.webp', description: AppTranslations.ofLocale(locale, 'skill_php_desc')),
      SkillModel(label: 'Python', imgUrl: 'ic_python.webp', description: AppTranslations.ofLocale(locale, 'skill_python_desc')),
      SkillModel(label: 'SQLite', imgUrl: 'ic_sqlite.webp', description: AppTranslations.ofLocale(locale, 'skill_sqlite_desc')),
      SkillModel(label: 'MySQL', imgUrl: 'ic_mysql.webp', description: AppTranslations.ofLocale(locale, 'skill_mysql_desc')),
      SkillModel(label: 'Git', imgUrl: 'ic_git.webp', description: AppTranslations.ofLocale(locale, 'skill_git_desc')),
      SkillModel(label: 'GitHub', imgUrl: 'ic_github.webp', description: AppTranslations.ofLocale(locale, 'skill_github_desc')),
      SkillModel(label: 'GitLab', imgUrl: 'ic_gitlab.webp', description: AppTranslations.ofLocale(locale, 'skill_gitlab_desc')),
      SkillModel(label: 'Figma', imgUrl: 'ic_figma.webp', description: AppTranslations.ofLocale(locale, 'skill_figma_desc')),
      SkillModel(label: 'Android Studio', imgUrl: 'ic_androidstudio.webp', description: AppTranslations.ofLocale(locale, 'skill_android_studio_desc')),
      SkillModel(label: 'VS Code', imgUrl: 'ic_vscode.webp', description: AppTranslations.ofLocale(locale, 'skill_vscode_desc')),
      SkillModel(label: 'Postman', imgUrl: 'ic_postman.webp', description: AppTranslations.ofLocale(locale, 'skill_postman_desc')),
    ];
  }

  static List<SkillModel> getUniqueList(String locale) {
    final seen = <String>{};
    return getListModel(locale).where((s) {
      final key = s.label.toLowerCase();
      if (seen.contains(key)) return false;
      seen.add(key);
      return true;
    }).toList();
  }
}
