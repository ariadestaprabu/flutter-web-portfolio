import 'dart:async';
import 'package:ariadesta/page/latest_page.dart';
import 'package:ariadesta/shared/shared_method.dart';
import 'package:ariadesta/shared/shared_value.dart';
import 'package:ariadesta/shared/translations.dart';
import 'package:ariadesta/widget/responsive_layout.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SectionMyLatestProject extends StatefulWidget {
  const SectionMyLatestProject({super.key});

  @override
  State<SectionMyLatestProject> createState() => _SectionMyLatestProjectState();
}

class _SectionMyLatestProjectState extends State<SectionMyLatestProject> {
  final ScrollController _scrollControllerMyLatestProject = ScrollController();
  bool _isMaxScroll = true;

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    Future.delayed(const Duration(seconds: 1), () {
      if (_scrollControllerMyLatestProject.hasClients) {
        double maxScrollExtent = _scrollControllerMyLatestProject.position.maxScrollExtent;
        double minScrollExtent = _scrollControllerMyLatestProject.position.minScrollExtent;
        double targetScrollPosition = _isMaxScroll ? minScrollExtent : maxScrollExtent;

        _scrollControllerMyLatestProject
            .animateTo(
          targetScrollPosition,
          duration: const Duration(seconds: 80),
          curve: Curves.linear,
        )
            .then((_) {
          _isMaxScroll = !_isMaxScroll;
          _startAutoScroll();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final getH = size.height;
    final getW = size.width;
    return ResposiveLayout.isSmallScreen(context) ? smallScreen(getH, getW) : largeScreen(getH, getW);
  }

  Widget smallScreen(double getH, getW) {
    return Container(
      margin: EdgeInsets.symmetric(
          vertical: ResposiveLayout.isSmallScreen(context) ? getH * 0.01 : getH * 0.03,
          horizontal: ResposiveLayout.isSmallScreen(context) ? getW * 0.01 : getW * 0.03),
      width: getW,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            AppTranslations.of(context, 'section_latest_project'),
            style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(
            height: 10,
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LatestPage(imagePrefix: 'img_nusatic', imageExt: 'webp')),
              );
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: getH * 0.4,
              width: getW * 0.7,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                image: AssetImage('assets/images/img_bgapp2.webp'),
                alignment: Alignment.bottomCenter,
                fit: BoxFit.fitHeight,
                filterQuality: FilterQuality.high,
              )),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                controller: _scrollControllerMyLatestProject,
                reverse: true,
                child: Row(
                    children: List.generate(
                        30,
                        (index) => Padding(
                              padding: const EdgeInsets.all(10),
                              child: Image.asset(
                                'assets/img_nusatic/img_nusatic${index + 1}.webp',
                                height: getH * 0.4,
                                fit: BoxFit.fitHeight,
                              ),
                            ))),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            child: descNusaticItems(),
          ),
        ],
      ),
    );
  }

  Widget largeScreen(double getH, double getW) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: getH * 0.05),
      width: getW,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            AppTranslations.of(context, 'section_latest_project'),
            style: Theme.of(context).textTheme.displayMedium!.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(
            height: 19,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(padding: const EdgeInsets.all(10), width: getW * 0.4, child: descNusaticItems()),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LatestPage(imagePrefix: 'img_nusatic', imageExt: 'webp')),
                  );
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: getW * 0.4,
                  height: getH * 0.7,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                    image: AssetImage('assets/images/img_bgapp2.webp'),
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                  )),
                  child: ShaderMask(
                    shaderCallback: (Rect bounds) {
                      return LinearGradient(
                        colors: [
                          Theme.of(context).colorScheme.shadow,
                          Colors.transparent,
                          Colors.transparent,
                          Theme.of(context).colorScheme.shadow
                        ],
                        stops: const [0.0, 0.1, 0.9, 1.0],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ).createShader(bounds);
                    },
                    blendMode: BlendMode.dstOut,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      reverse: true,
                      controller: _scrollControllerMyLatestProject,
                      child: Row(
                          children: List.generate(
                              30,
                              (index) => Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Image.asset(
                                      'assets/img_nusatic/img_nusatic${index + 1}.webp',
                                      height: getW * 0.3,
                                      fit: BoxFit.fitWidth,
                                    ),
                                  ))),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget descNusaticItems() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10), color: Theme.of(context).colorScheme.secondary),
              child: Text(
                'NUSATIC',
                textAlign: TextAlign.center,
                style:
                    Theme.of(context).textTheme.titleSmall!.copyWith(color: Theme.of(context).colorScheme.onSecondary),
              ),
            ),
            Text(AppTranslations.of(context, 'nusatic_date')),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        const SizedBox(
          height: 10,
        ),
        Text(AppTranslations.of(context, 'nusatic_desc')),
        const SizedBox(
          height: 10,
        ),
        Text(AppTranslations.of(context, 'nusatic_tech_desc')),
        const SizedBox(
          height: 10,
        ),
        const SizedBox(
          height: 10,
        ),
        Text(AppTranslations.of(context, 'tech_used'),
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: Theme.of(context).colorScheme.secondary, fontWeight: FontWeight.bold)),
        const SizedBox(
          height: 10,
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Wrap(
            direction: Axis.horizontal,
            runSpacing: 10,
            spacing: 10,
            children: [
              featureText(AppTranslations.of(context, 'tech_frontend'), 'Flutter', nusaticFlutterGithub),
              featureText(AppTranslations.of(context, 'tech_backend'), 'Laravel', nusaticLaravelGithub),
              featureText(AppTranslations.of(context, 'tech_api'), 'Postman Collection', nusaticPostman),
              featureText(AppTranslations.of(context, 'tech_database'), 'MySql', 'https://www.mysql.com/'),
              featureText(AppTranslations.of(context, 'tech_payment'), 'Xendit', 'https://xendit.co/'),
              featureText(AppTranslations.of(context, 'Download App'), 'Nusatic App', 'https://nusatic.app/download')
            ],
          ),
        ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }

  Widget featureText(String label, String value, String linkUrl) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '•',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Theme.of(context).colorScheme.primary),
        ),
        const SizedBox(width: 3),
        Text.rich(
          TextSpan(
            children: <TextSpan>[
              TextSpan(
                text: label,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const TextSpan(
                text: ' : ',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextSpan(
                text: value,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w500),
                recognizer: TapGestureRecognizer()
                  ..onTap = () async {
                    await iconLaunchURL(linkUrl);
                  },
              ),
            ],
          ),
        )
      ],
    );
  }

  @override
  void dispose() {
    _scrollControllerMyLatestProject.dispose();
    super.dispose();
  }
}
