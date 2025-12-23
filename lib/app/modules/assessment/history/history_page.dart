import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../const/color.dart';
import '../../../routes/app_routes.dart';
import 'history_controller.dart';

class HistoryPage extends GetView<HistoryController> {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.load();

    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: Obx(() {
        if (controller.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.rows.isEmpty) {
          return const Center(child: Text("No saved results yet."));
        }
        return ListView.builder(
          itemCount: controller.rows.length,
          itemBuilder: (_, i) {
            final row = controller.rows[i];
            final createdAt = row['created_at'].toString();
            final result = controller.decode(row['result_json'].toString());

            return Card(
              child: ListTile(
                title: Text(
                  formatDateTime(row['created_at'].toString()),
                  style: TextStyle(
                    color: kPrimaryColor ,
                    fontSize: 17, fontWeight: FontWeight.w600
                  ),
                ),
                subtitle: Text(
                  "Facts: ${(result['facts_identified'] ?? []).length}",
                ),
                onTap: () => Get.toNamed(Routes.result, arguments: result),
              ),
            );
          },
        );
      }),
    );
  }

  String formatDateTime(String isoString) {
    final dt = DateTime.parse(isoString);
    return DateFormat('dd MMM yyyy, hh:mm:ss a').format(dt);
  }
}
