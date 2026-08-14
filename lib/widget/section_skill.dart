import 'package:ariadesta/model/model.dart';
import 'package:ariadesta/services/language_service.dart';
import 'package:ariadesta/shared/app_image.dart';
import 'package:ariadesta/shared/translations.dart';
import 'package:ariadesta/widget/responsive_layout.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SectionSkill extends StatefulWidget {
  final VoidCallback? onTap;

  const SectionSkill({super.key, this.onTap});

  @override
  State<SectionSkill> createState() => _SectionSkillState();
}

class _SectionSkillState extends State<SectionSkill> {
  final ScrollController _scrollControllerSkill = ScrollController();

  bool _isMaxScroll = false;

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    Future.delayed(const Duration(seconds: 1), () {
      if (_scrollControllerSkill.hasClients) {
        double maxScrollExtent = _scrollControllerSkill.position.maxScrollExtent;
        double minScrollExtent = _scrollControllerSkill.position.minScrollExtent;
        double targetScrollPosition = _isMaxScroll ? minScrollExtent : maxScrollExtent;

        _scrollControllerSkill
            .animateTo(
          targetScrollPosition,
          duration: const Duration(seconds: 35),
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
    final locale = context.watch<LanguageProvider>().locale;
    final listSkill = SkillModel.getListModel(locale);
    final screenSize = MediaQuery.of(context).size;
    final getH = screenSize.height;
    return Column(
      children: [
        SizedBox(
          height: getH * 0.03,
        ),
        Text(
          AppTranslations.of(context, 'section_skills'),
          style: ResposiveLayout.isSmallScreen(context)
              ? Theme.of(context).textTheme.titleLarge!.copyWith(color: Theme.of(context).colorScheme.primary)
              : Theme.of(context).textTheme.displayMedium!.copyWith(color: Theme.of(context).colorScheme.primary),
        ),
        SizedBox(
          height: getH * 0.03,
        ),
        Text(AppTranslations.of(context, 'skills_subtitle')),
        InkWell(
          onTap: () => widget.onTap?.call(),
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            height: getH * 0.15,
            // margin: const EdgeInsets.symmetric(vertical: 10),
            child: Stack(
              children: [
                Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 10, horizontal: ResposiveLayout.isSmallScreen(context) ? 20 : 100),
                  child: SingleChildScrollView(
                    controller: _scrollControllerSkill,
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Row(
                        children: listSkill.map((data) => iconSkill(icUrl: data.imgUrl, label: data.label)).toList()),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: ResposiveLayout.isSmallScreen(context) ? 20 : 60,
                  child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                          color: Theme.of(context).disabledColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8)),
                      child: Icon(
                        Icons.zoom_out_map_rounded,
                        size: ResposiveLayout.isSmallScreen(context) ? 14 : 20,
                      )),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: getH * 0.03,
        ),
      ],
    );
  }

  Widget iconSkill({required String icUrl, required String label}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: ResposiveLayout.isSmallScreen(context) ? 20 : 50),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          AppImage(
            'assets/icons/$icUrl',
            width: MediaQuery.of(context).size.height * (ResposiveLayout.isSmallScreen(context) ? 0.05 : 0.07),
            fit: BoxFit.fitWidth,
            filterQuality: FilterQuality.high,
          ),
          Text(label)
        ],
      ),
    );
  }

  @override
  void dispose() {
    _scrollControllerSkill.dispose();
    super.dispose();
  }
}
