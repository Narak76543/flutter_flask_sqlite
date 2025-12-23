import 'package:career_app/const/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final data = Map<String, dynamic>.from(Get.arguments);

    final facts = (data['facts_identified'] ?? []) as List;
    final recs = (data['recommendations'] ?? []) as List;

    return Scaffold(
      appBar: AppBar(
          title: const Text("Results")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Facts Identified",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: facts
                .map(
                  (e) => Chip(
                    backgroundColor: kPrimaryColor,
                    label: Text(e.toString()),
                    labelStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),

          const Text(
            "Recommendations",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: kPrimaryColor,
            ),
          ),
          const SizedBox(height: 10),
          ...recs.map((r) {
            final rr = Map<String, dynamic>.from(r);
            return Card(
              child: ListTile(
                title: Text(
                  (rr['career'] ?? rr['title'] ?? 'Career').toString(),
                  style: TextStyle(
                    color: kPrimaryColor,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: rr['confidence'] != null
                    ? Text("Score: ${toPercent(rr['confidence'])}")
                    : null,
              ),
            );
          }),
        ],
      ),
    );
  }

  String toPercent(dynamic value) {
    if (value is num) {
      return "${(value * 100).round()}%";
    }
    return "0%";
  }
}
