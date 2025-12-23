import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../assessment/assessment_page.dart';
import '../json_view/json_page.dart';
import '../about/about_page.dart';
import 'home_controller.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = const [
      AssessmentPage(),
      JsonPage(),
      AboutPage(),
    ];

    return Obx(() {
      return Scaffold(
        body: IndexedStack(
          index: controller.tabIndex.value,
          children: pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          // showSelectedLabels: false,
          // showUnselectedLabels: false,
          currentIndex: controller.tabIndex.value,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.checklist),
              label: "Assessment",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.data_object),
              label: "JSON",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.info_outline),
              label: "About",
            ),
          ],
        ),
      );
    });
  }
}
