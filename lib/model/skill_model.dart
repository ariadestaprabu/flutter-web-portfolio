class SkillModel {
  String label;
  String imgUrl;
  String description;

  SkillModel({
    required this.label,
    required this.imgUrl,
    this.description = '',
  });

  static List<SkillModel> getListModel() {
    return [
      SkillModel(label: 'Flutter', imgUrl: 'ic_flutter.webp', description: 'Cross-platform UI framework for building natively compiled apps from a single codebase'),
      SkillModel(label: 'Dart', imgUrl: 'ic_dart.webp', description: 'Client-optimized programming language for fast apps on any platform'),
      SkillModel(label: 'Firebase', imgUrl: 'ic_firebase.webp', description: 'Backend-as-a-Service platform providing authentication, database, hosting, and more'),
      SkillModel(label: 'Laravel', imgUrl: 'ic_laravel.webp', description: 'PHP web framework with elegant syntax for building robust web applications'),
      SkillModel(label: 'PHP', imgUrl: 'ic_php.webp', description: 'Server-side scripting language for dynamic web development'),
      SkillModel(label: 'Python', imgUrl: 'ic_python.webp', description: 'Versatile programming language for web, data science, and automation'),
      SkillModel(label: 'SQLite', imgUrl: 'ic_sqlite.webp', description: 'Lightweight embedded relational database engine'),
      SkillModel(label: 'MySQL', imgUrl: 'ic_mysql.webp', description: 'Popular open-source relational database management system'),
      SkillModel(label: 'Git', imgUrl: 'ic_git.webp', description: 'Distributed version control system for tracking code changes'),
      SkillModel(label: 'GitHub', imgUrl: 'ic_github.webp', description: 'Code hosting platform with collaboration and CI/CD tools'),
      SkillModel(label: 'GitLab', imgUrl: 'ic_gitlab.webp', description: 'DevOps platform for source code management and CI/CD pipelines'),
      SkillModel(label: 'Figma', imgUrl: 'ic_figma.webp', description: 'Cloud-based UI/UX design tool for collaborative interface design'),
      SkillModel(label: 'Android Studio', imgUrl: 'ic_androidstudio.webp', description: 'Official IDE for Android development based on IntelliJ'),
      SkillModel(label: 'VS Code', imgUrl: 'ic_vscode.webp', description: 'Lightweight code editor with extensive extension ecosystem'),
      SkillModel(label: 'Postman', imgUrl: 'ic_postman.webp', description: 'API development platform for testing and documenting APIs'),
      SkillModel(label: 'Flutter', imgUrl: 'ic_flutter.webp', description: 'Cross-platform UI framework for building natively compiled apps from a single codebase'),
      SkillModel(label: 'Dart', imgUrl: 'ic_dart.webp', description: 'Client-optimized programming language for fast apps on any platform'),
      SkillModel(label: 'Firebase', imgUrl: 'ic_firebase.webp', description: 'Backend-as-a-Service platform providing authentication, database, hosting, and more'),
      SkillModel(label: 'Laravel', imgUrl: 'ic_laravel.webp', description: 'PHP web framework with elegant syntax for building robust web applications'),
      SkillModel(label: 'PHP', imgUrl: 'ic_php.webp', description: 'Server-side scripting language for dynamic web development'),
      SkillModel(label: 'Python', imgUrl: 'ic_python.webp', description: 'Versatile programming language for web, data science, and automation'),
      SkillModel(label: 'SQLite', imgUrl: 'ic_sqlite.webp', description: 'Lightweight embedded relational database engine'),
      SkillModel(label: 'MySQL', imgUrl: 'ic_mysql.webp', description: 'Popular open-source relational database management system'),
      SkillModel(label: 'Git', imgUrl: 'ic_git.webp', description: 'Distributed version control system for tracking code changes'),
      SkillModel(label: 'GitHub', imgUrl: 'ic_github.webp', description: 'Code hosting platform with collaboration and CI/CD tools'),
      SkillModel(label: 'GitLab', imgUrl: 'ic_gitlab.webp', description: 'DevOps platform for source code management and CI/CD pipelines'),
      SkillModel(label: 'Figma', imgUrl: 'ic_figma.webp', description: 'Cloud-based UI/UX design tool for collaborative interface design'),
      SkillModel(label: 'Android Studio', imgUrl: 'ic_androidstudio.webp', description: 'Official IDE for Android development based on IntelliJ'),
      SkillModel(label: 'VS Code', imgUrl: 'ic_vscode.webp', description: 'Lightweight code editor with extensive extension ecosystem'),
      SkillModel(label: 'Postman', imgUrl: 'ic_postman.webp', description: 'API development platform for testing and documenting APIs'),
    ];
  }

  static List<SkillModel> getUniqueList() {
    final seen = <String>{};
    return getListModel().where((s) {
      final key = s.label.toLowerCase();
      if (seen.contains(key)) return false;
      seen.add(key);
      return true;
    }).toList();
  }
}
