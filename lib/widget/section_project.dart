import 'package:ariadesta/model/model.dart';
import 'package:ariadesta/services/language_service.dart';
import 'package:ariadesta/shared/app_image.dart';
import 'package:ariadesta/shared/shared_method.dart';
import 'package:ariadesta/shared/translations.dart';
import 'package:ariadesta/widget/responsive_layout.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SectionProject extends StatefulWidget {
  const SectionProject({super.key});

  @override
  State<SectionProject> createState() => _SectionProjectState();
}

class _SectionProjectState extends State<SectionProject> {
  int currentIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.7);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final getH = size.height;
    final getW = size.width;
    final locale = context.watch<LanguageProvider>().locale;
    List<ProjectModel> listProject = ProjectModel.getListModel(locale);
    return ResposiveLayout.isSmallScreen(context)
        ? Column(
            children: [
              SizedBox(
                height: getH * 0.03,
              ),
              Text(
                AppTranslations.of(context, 'section_project'),
                style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Theme.of(context).colorScheme.primary),
              ),
              SizedBox(
                height: getH * 0.03,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: listProject
                      .map(
                        (item) => projectCardSmallScreen(context, getH, getW * 0.6, data: item),
                      )
                      .toList(),
                ),
              ),
              SizedBox(
                height: getH * 0.03,
              ),
            ],
          )
        : Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const SizedBox(
                height: 20,
              ),
              Text(
                AppTranslations.of(context, 'section_project'),
                style:
                    Theme.of(context).textTheme.displayMedium!.copyWith(color: Theme.of(context).colorScheme.primary),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: getW * 0.02),
                height: getH * 0.45,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                        // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      padding: const EdgeInsets.all(20),
                      icon: Icon(Icons.arrow_back_ios_rounded, color: Theme.of(context).colorScheme.primary),
                      onPressed: currentIndex > 0
                          ? () => _pageController.previousPage(
                              duration: const Duration(milliseconds: 300), curve: Curves.easeInOut)
                          : null,
                    ),
                    const SizedBox(
                      width: 17,
                    ),
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: listProject.length,
                        onPageChanged: (i) => setState(() => currentIndex = i),
                        itemBuilder: (_, i) => Padding(
                          padding: EdgeInsets.symmetric(horizontal: getW * 0.02),
                          child: projectCard(context, getH, getW, data: listProject[i]),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 17,
                    ),
                    IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                        // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      padding: const EdgeInsets.all(20),
                      // splashColor: Colors.amber,
                      icon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      onPressed: currentIndex < listProject.length - 1
                          ? () => _pageController.nextPage(
                              duration: const Duration(milliseconds: 300), curve: Curves.easeInOut)
                          : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 30,
              ),
            ],
          );
  }

  Widget projectCardSmallScreen(
    BuildContext context,
    double getH,
    double getW, {
    required ProjectModel data,
  }) {
    return Container(
      width: getW,
      margin: EdgeInsets.all(getW * 0.05),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.2),
        border: Border.all(color: Theme.of(context).hintColor.withValues(alpha: 0.2), width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AppImage(
                'assets/images/${data.image.first}',
                opacity: const AlwaysStoppedAnimation(0.9),
                fit: BoxFit.fitWidth,
              )),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10), color: Theme.of(context).colorScheme.secondary),
                child: Text(
                  data.app.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall!
                      .copyWith(color: Theme.of(context).colorScheme.onSecondary),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text('Project from ${data.label}'),
              const SizedBox(
                height: 20,
              ),
              Column(
                children: data.listPoin
                    .map((text) => Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '•',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(fontWeight: FontWeight.w900, color: Theme.of(context).colorScheme.primary),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                text,
                                style: Theme.of(context).textTheme.bodySmall!,
                              ),
                            ),
                          ],
                        ))
                    .toList(),
              ),
              Container(
                alignment: Alignment.bottomRight,
                child: IconButton(
                  icon: Icon(
                    Icons.open_in_new,
                    size: 30,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onPressed: () async {
                    await iconLaunchURL(data.url);
                  },
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget projectCard(
    BuildContext context,
    double getH,
    double getW, {
    required ProjectModel data,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: getH * 0.01),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border.all(color: Theme.of(context).hintColor.withValues(alpha: 0.2), width: 1),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.2),
              spreadRadius: 0.1,
              blurRadius: 10,
              offset: const Offset(-3, 3),
            ),
          ]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AppImage(
                'assets/images/${data.image.first}',
                width: MediaQuery.of(context).size.width * 0.2,
                opacity: const AlwaysStoppedAnimation(0.9),
                fit: BoxFit.fitWidth,
              )),
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 10, left: 20),
              child: SingleChildScrollView(
                child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    child: Text(
                      data.app.toUpperCase(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall!
                          .copyWith(color: Theme.of(context).colorScheme.onSecondary),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text('Project from ${data.label}'),
                  const SizedBox(
                    height: 20,
                  ),
                  Column(
                    children: data.listPoin
                        .map((text) => Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '•',
                                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w900, color: Theme.of(context).colorScheme.primary),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    text,
                                    // style: Theme.of(context).textTheme.bodySmall!,
                                  ),
                                ),
                              ],
                            ))
                        .toList(),
                  ),
                  // const Spacer(),
                  
                ],
              ),
              ),
            ),
          ),
          Align(
            // bottom: 0,
            alignment: Alignment.bottomRight,
            child: IconButton(
              icon: Icon(
                Icons.open_in_new,
                size: 30,
                color: Theme.of(context).colorScheme.primary,
              ),
              onPressed: () async {
                await iconLaunchURL(data.url);
              },
            ),
          )
        ],
      ),
    );
  }
}
