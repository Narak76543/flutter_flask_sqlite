import 'dart:convert';
import 'package:get/get.dart';
import '../../../ data/services/local/repositories/app_repository.dart';

class HistoryController extends GetxController {
  final AppRepository repo;
  HistoryController(this.repo);

  final rows = <Map<String, dynamic>>[].obs;
  final loading = false.obs;

  Future<void> load() async {
    loading.value = true;
    rows.assignAll(await repo.getHistory());
    loading.value = false;
  }

  Map<String, dynamic> decode(String jsonStr) =>
      Map<String, dynamic>.from(jsonDecode(jsonStr));
}
