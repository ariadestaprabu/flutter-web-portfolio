import 'package:ariadesta/services/download_service.dart';
import 'package:ariadesta/services/language_service.dart';
import 'package:ariadesta/services/theme_service.dart';
import 'package:ariadesta/shared/translations.dart';
import 'package:ariadesta/widget/responsive_layout.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

PreferredSizeWidget customAppBar(BuildContext context, {required Function(String) onTapToSection, bool showBack = false}) {
  final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
  final lang = context.watch<LanguageProvider>();
  Widget navButton(String label, String section) {
    return TextButton(
        onPressed: () => onTapToSection(section),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge,
        ));
  }

  return ResposiveLayout.isSmallScreen(context)
      ? AppBar(
          leading: ResposiveLayout.isSmallScreen(context)
              ? showBack
                  ? IconButton(
                      icon: const Icon(Icons.arrow_back_ios),
                      onPressed: () => Navigator.pop(context),
                    )
                  : Builder(
                      builder: (context) {
                        return IconButton(
                          icon: const Icon(Icons.menu),
                          onPressed: () {
                            Scaffold.of(context).openDrawer();
                          },
                          tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
                        );
                      },
                    )
              : null,
          title: ListTile(
            leading: ImageIcon(
              const AssetImage('assets/logo/logo.webp'),
              color: Theme.of(context).colorScheme.primary,
              size: 30,
            ),
            onTap: () => onTapToSection('hero'),
            title: const Text("ADP", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          elevation: 4,
          centerTitle: false,
          actions: [
            IconButton(
              onPressed: () {
                themeProvider.toggleTheme();
              },
              icon: ImageIcon(AssetImage((themeProvider.themeMode == ThemeMode.light)
                  ? 'assets/icons/ic_moon.webp'
                  : 'assets/icons/ic_sun.webp',
                  )),
              iconSize: 30,
            ),
            IconButton(
              onPressed: () => lang.toggleLanguage(),
              icon: Text(
                ' ${lang.oppositeLocale.toUpperCase()}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              iconSize: 25,
            ),
            const SizedBox(
              width: 10,
            ),
          ],
        )
      : AppBar(
          leading: IconButton(
              icon: ImageIcon(
                const AssetImage(
                  'assets/logo/logo.webp',
                ),
                size: 40,
                color: Theme.of(context).colorScheme.primary,
              ),
              onPressed: () => onTapToSection('hero')),
          title: const Text("ADP", style: TextStyle(fontWeight: FontWeight.bold)),
          elevation: 4,
          centerTitle: false,
          actions: [
            navButton(AppTranslations.of(context, 'nav_about'), "about"),
            navButton(AppTranslations.of(context, 'nav_latest'), "latest"),
            navButton(AppTranslations.of(context, 'nav_experience'), "experience"),
            navButton(AppTranslations.of(context, 'nav_project'), "project"),
            navButton(AppTranslations.of(context, 'nav_contact'), "contact"),
            const SizedBox(
              width: 10,
            ),
            IconButton(
              onPressed: () {
                themeProvider.toggleTheme();
              },
              icon: ImageIcon(AssetImage((themeProvider.themeMode == ThemeMode.light)
                  ? 'assets/icons/ic_moon.webp'
                  : 'assets/icons/ic_sun.webp')),
              iconSize: 30,
            ),
            IconButton(
              onPressed: () => lang.toggleLanguage(),
              icon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.language, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(
                    width: 2,
                  ),
                  Text(
                    lang.oppositeLocale.toUpperCase(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Consumer<DownloadProvider>(builder: (context, download, child) {
              return FilledButton(
                  onPressed: download.isLoading
                      ? null
                      : () async {
                          await download.downloadCV(context);
                        },
                  child: download.isLoading
                      ? Text(AppTranslations.of(context, 'loading'))
                      : Text(AppTranslations.of(context, 'download_cv')));
            }),
            const SizedBox(
              width: 30,
            ),
          ],
        );
}
