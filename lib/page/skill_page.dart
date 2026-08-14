import 'package:ariadesta/animation/animation.dart';
import 'package:ariadesta/model/model.dart';
import 'package:ariadesta/services/language_service.dart';
import 'package:ariadesta/shared/app_image.dart';
import 'package:ariadesta/widget/section_navbar.dart';
import 'package:ariadesta/widget/section_drawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SkillPage extends StatelessWidget {
  const SkillPage({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LanguageProvider>().locale;
    final skills = SkillModel.getUniqueList(locale);
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth < 600 ? 2 : (screenWidth < 1000 ? 3 : 6);

    return Scaffold(
      appBar: customAppBar(
        context,
        showBack: true,
        onTapToSection: (section) => Navigator.pop(context, section),
      ),
      drawer: customDrawer(
        context,
        onTapToSection: (section) => Navigator.pop(context, section),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: skills.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 0.9,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final skill = skills[index];
            return CustomAnimation(
              delay: Duration(milliseconds: 500 +  index * 100),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppImage(
                        'assets/icons/${skill.imgUrl}',
                        height: 48,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        skill.label,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        skill.description,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
