import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../ data/services/local/repositories/app_repository.dart';
import '../../routes/app_routes.dart';

class AssessmentController extends GetxController {
  final AppRepository repo;
  AssessmentController(this.repo);

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  final facts = <Map<String, dynamic>>[].obs;
  final answers = <String, bool>{}.obs;

  final loading = false.obs;
  final error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadFacts();
  }

  Future<void> loadFacts() async {
    loading.value = true;
    error.value = '';
    try {
      final data = await repo.getFacts();
      facts.assignAll(data);

      answers.clear();
      for (final f in data) {
        answers[f['id'] as String] = false;
      }
    } catch (e) {
      error.value = e.toString();
    } finally {
      loading.value = false;
    }
  }

  void toggle(String id, bool value) => answers[id] = value;

  Future<void> submit() async {
    if (nameCtrl.text.trim().isEmpty) {
      error.value = "Please enter your name.";
      return;
    }
    if (!answers.values.any((v) => v == true)) {
      error.value = "Select at least one strength.";
      return;
    }

    loading.value = true;
    error.value = '';
    try {
      final result = await repo.submitAndSave(
        answers: Map<String, bool>.from(answers),
        name: nameCtrl.text.trim(),
        email: emailCtrl.text.trim(),
      );
      Get.toNamed(Routes.result, arguments: result);
    } catch (e) {
      error.value = e.toString();
    } finally {
      loading.value = false;
    }
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    super.onClose();
  }
}
