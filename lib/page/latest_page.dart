import 'package:ariadesta/page/image_viewer.dart';
import 'package:ariadesta/widget/section_navbar.dart';
import 'package:ariadesta/widget/section_drawer.dart';
import 'package:flutter/material.dart';

class LatestPage extends StatelessWidget {
  const LatestPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth < 600 ? 2 : (screenWidth < 1000 ? 3 : 6);

    return Scaffold(
      appBar: customAppBar(
        context,
        onTapToSection: (section) => Navigator.pop(context),
      ),
      drawer: customDrawer(
        context,
        onTapToSection: (section) => Navigator.pop(context),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 30),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final imageWidth = (constraints.maxWidth - 8 * (crossAxisCount - 1)) / crossAxisCount;
              return Wrap(
                spacing: 8,
                runSpacing: 20,
                children: List.generate(30, (index) =>
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ImageViewer(
                            initialIndex: index,
                            totalImages: 30,
                            imagePathBuilder: (i) => 'assets/img_cuan/img_cuan${i + 1}.webp',
                          ),
                        ),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SizedBox(
                        width: imageWidth,
                        child: Image.asset(
                          'assets/img_cuan/img_cuan${index + 1}.webp',
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
