import 'package:get/get.dart';
import '../config.dart';
import '../ data/services/api_service.dart';
import '../ data/services/local/repositories/app_repository.dart';
import '../modules/assessment/assessment_controller.dart';
import '../modules/assessment/history/history_controller.dart';
import '../modules/home/home_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    final api = ApiService(AppConfig.baseUrl);
    final repo = AppRepository(api);

    Get.put<AppRepository>(repo, permanent: true);
    Get.put(HomeController(), permanent: true);
    Get.put(AssessmentController(Get.find()), permanent: true);
    Get.put(HistoryController(Get.find()), permanent: true);
  }
}
