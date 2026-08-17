import 'package:ariadesta/services/download_service.dart';
import 'package:ariadesta/shared/app_image.dart';
import 'package:ariadesta/shared/translations.dart';
import 'package:ariadesta/widget/responsive_layout.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SectionHero extends StatelessWidget {
  const SectionHero({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final getH = screenSize.height;
    final getW = screenSize.width;
    return ResposiveLayout.isSmallScreen(context)
        ? Container(
            margin: EdgeInsets.symmetric(
              vertical: getH * 0.05,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.2),
                  spreadRadius: 0.1,
                  blurRadius: 10,
                  offset: const Offset(2, 10),
                ),
              ],
            ),
            child: SizedBox(
              height: getH * 0.55,
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  Positioned(
                    left: 40,
                    top: 10,
                    child: Consumer<DownloadProvider>(builder: (context, download, child) {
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
                  ),
                  Align(
                      alignment: Alignment.bottomRight,
                      child: SizedBox(
                        width: getW * 0.4,
                        height: getH * 0.5,
                        child: Stack(
                          children: [
                            AppImage(
                              'assets/images/img_profile.png',
                              width: getW * 0.4,
                              height: getH * 0.5,
                              opacity: const AlwaysStoppedAnimation(0.8),
                              alignment: Alignment.topLeft,
                              fit: BoxFit.cover,
                            ),
                            AnimatedOpacity(
                              curve: Curves.easeInToLinear,
                              alwaysIncludeSemantics: true,
                              duration: const Duration(milliseconds: 1000),
                              opacity: Theme.of(context).brightness == Brightness.light ? 0.6 : 0.0,
                              child: AppImage(
                                'assets/images/img_profile_light.png',
                                width: getW * 0.4,
                                height: getH * 0.5,
                                opacity: const AlwaysStoppedAnimation(0.8),
                                alignment: Alignment.topLeft,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      )),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      margin: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: Theme.of(context).cardColor.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(5)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppTranslations.of(context, 'hero_title_small'),
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(color: Theme.of(context).colorScheme.primary),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            AppTranslations.of(context, 'hero_description'),
                            textAlign: TextAlign.justify,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          LinearProgressIndicator(
                            valueColor: AlwaysStoppedAnimation(
                              Theme.of(context).colorScheme.primary,
                            ),
                            value: 0.3,
                            minHeight: 2,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        : Container(
            padding: EdgeInsets.symmetric( horizontal:getW * 0.01),
            margin: EdgeInsets.symmetric(vertical: getH * 0.1, horizontal: getW * 0.03),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).brightness == Brightness.dark
                      ? Theme.of(context).colorScheme.onSecondary
                      : Theme.of(context).colorScheme.secondary,
                  Theme.of(context).cardColor,
                  Theme.of(context).cardColor,
                ],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.2),
                  spreadRadius: 0.1,
                  blurRadius: 10,
                  offset: const Offset(20, 15),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 55,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppTranslations.of(context, 'hero_title_large'),
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium!
                              .copyWith(color: Theme.of(context).colorScheme.primary),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 30, top: 10),
                          child: Text(
                            AppTranslations.of(context, 'hero_description'),
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        LinearProgressIndicator(
                          valueColor: AlwaysStoppedAnimation(
                            Theme.of(context).colorScheme.primary,
                          ),
                          value: 0.3,
                          minHeight: 2,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 40,
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: SizedBox(
                      height: getH * 0.5,
                      child: Stack(
                        children: [
                          AppImage(
                            'assets/images/img_profile.png',
                            height: getH * 0.5,
                            opacity: const AlwaysStoppedAnimation(0.8),
                            alignment: Alignment.bottomRight,
                            fit: BoxFit.fitHeight,
                            filterQuality: FilterQuality.high,
                          ),
                          AnimatedOpacity(
                            curve: Curves.easeInToLinear,
                            alwaysIncludeSemantics: true,
                            duration: const Duration(milliseconds: 1000),
                            opacity: Theme.of(context).brightness == Brightness.light ? 0.6 : 0.0,
                            child: AppImage(
                              'assets/images/img_profile_light.png',
                              height: getH * 0.5,
                              opacity: const AlwaysStoppedAnimation(0.8),
                              alignment: Alignment.bottomRight,
                              fit: BoxFit.fitHeight,
                              filterQuality: FilterQuality.high,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
  }

  Widget iconLabel({required Icon icon, required String label}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        const SizedBox(
          width: 5,
        ),
        Text(label),
      ],
    );
  }
}
