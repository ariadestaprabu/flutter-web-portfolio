import 'package:ariadesta/model/model.dart';
import 'package:ariadesta/shared/translations.dart';
import 'package:ariadesta/widget/responsive_layout.dart';
import 'package:ariadesta/page/skill_page.dart';
import 'package:flutter/material.dart';

class SectionSkill extends StatefulWidget {
  const SectionSkill({super.key});

  @override
  State<SectionSkill> createState() => _SectionSkillState();
}

class _SectionSkillState extends State<SectionSkill> {
  final ScrollController _scrollControllerSkill = ScrollController();
  final List<SkillModel> listSkill = SkillModel.getListModel();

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
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SkillPage(skills: SkillModel.getUniqueList()),
              ),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: getH * 0.15,
            margin: const EdgeInsets.symmetric(vertical: 10),
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: ResposiveLayout.isSmallScreen(context) ? 20 : 100),
            child: SingleChildScrollView(
              controller: _scrollControllerSkill,
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Row(children: listSkill.map((data) => iconSkill(icUrl: data.imgUrl, label: data.label)).toList()),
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
          Image.asset(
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
