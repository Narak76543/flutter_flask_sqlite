import 'package:get/get.dart';
import '../modules/assessment/assessment_page.dart';
import '../modules/result/result_page.dart';
import '../modules/assessment/history/history_page.dart';
import '../modules/home/home_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.home, page: () => const HomePage()),
    GetPage(name: Routes.assessment, page: () => const AssessmentPage()),
    GetPage(name: Routes.result, page: () => const ResultPage()),
    GetPage(name: Routes.history, page: () => const HistoryPage()),
  ];
}
