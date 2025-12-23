import 'package:career_app/app/modules/assessment/history/history_page.dart';
import 'package:career_app/const/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'assessment_controller.dart';
import '../../routes/app_routes.dart';

class AssessmentPage extends GetView<AssessmentController> {
  const AssessmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Teal background like your web UI
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF00A7A7), Color(0xFF00BABA)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              // padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: _MainCard(controller: controller),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MainCard extends StatelessWidget {
  final AssessmentController controller;
  const _MainCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Obx(() {
          // Loading state (facts fetching)
          if (controller.loading.value && controller.facts.isEmpty) {
            return const SizedBox(
              height: 350,
              child: Center(child: CircularProgressIndicator()),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(),
              const SizedBox(height: 16),
              _UserInfo(controller: controller),
              const SizedBox(height: 14),
              _ErrorBox(message: controller.error.value),
              _StrengthsList(controller: controller),
              const SizedBox(height: 18),
              _SubmitSection(controller: controller),

            ],
          );
        }),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Left title block
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      "Career Recommendation\nSystem",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        height: 1.15,
                        color: kPrimaryColor
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6),
              Text(
                "Expert System Test Interface",
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),

        const SizedBox(width: 12),
        Container(
          // width: 170,
          height: 105,
          decoration: BoxDecoration(
            color: const Color(0xFFF2F6F7),
            borderRadius: BorderRadius.circular(14),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              'assets/ai.gif',
              fit: BoxFit.contain,
            ),
          ),
        ),

      ],
    );
  }
}

class _UserInfo extends StatelessWidget {
  final AssessmentController controller;
  const _UserInfo({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.person_outline, size: 20 , color: kPrimaryColor),
            SizedBox(width: 6),
            Text("User Information", style: TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
        const SizedBox(height: 10),

        // Responsive fields: if narrow screen stack; if wide, two columns
        LayoutBuilder(
          builder: (context, constraints) {
            final twoCols = constraints.maxWidth >= 520;

            final nameField = TextField(
              controller: controller.nameCtrl,
              decoration: InputDecoration(
                labelText: "Name",
                hintText: "Enter your name",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(7)),
              ),
            );

            final emailField = TextField(
              controller: controller.emailCtrl,
              decoration: InputDecoration(
                labelText: "Email",
                hintText: "Enter your email",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(7)),
              ),
            );

            if (!twoCols) {
              return Column(
                children: [
                  nameField,
                  const SizedBox(height: 12),
                  emailField,
                ],
              );
            }

            return Row(
              children: [
                Expanded(child: nameField),
                const SizedBox(width: 12),
                Expanded(child: emailField),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ErrorBox extends StatelessWidget {
  final String message;
  const _ErrorBox({required this.message});

  @override
  Widget build(BuildContext context) {
    if (message.trim().isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Text(
        message,
        style: const TextStyle(color: Colors.red),
      ),
    );
  }
}

class _StrengthsList extends StatelessWidget {
  final AssessmentController controller;
  const _StrengthsList({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Select Your Strengths", style: TextStyle(fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),

        Obx(() {
          if (controller.facts.isEmpty) {
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F9FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE6ECEE)),
              ),
              child: const Text("No facts loaded. Check API connection."),
            );
          }

          return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.facts.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) {
              final f = controller.facts[i];

              final id = (f['id'] ?? 'f$i').toString();
              final title = (f['name'] ?? f['question'] ?? id).toString();
              final subtitle = (f['description'] ?? '').toString();

              return Obx(() {
                final checked = controller.answers[id] ?? false;

                return Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F9FA),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE6ECEE)),
                  ),
                  child: Row(
                    children: [
                      // left vertical accent bar
                      Container(
                        width: 5,
                        height: 70,
                        decoration: BoxDecoration(
                          color: const Color(0xFF00A7A7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      Expanded(
                        child: CheckboxListTile(
                          value: checked,
                          activeColor: kPrimaryColor,
                          checkColor: Colors.white,
                          onChanged: (v) => controller.toggle(id, v ?? false),
                          title: Text(title, style: const TextStyle(color :Color(0xFF00A7A7 ), fontWeight: FontWeight.w700)),
                          subtitle: subtitle.isNotEmpty ? Text(subtitle, style: TextStyle(fontSize: 12)) : null,
                          controlAffinity: ListTileControlAffinity.leading,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ],
                  ),
                );
              });
            },
          );
        }),
      ],
    );
  }
}

class _SubmitSection extends StatelessWidget {
  final AssessmentController controller;
  const _SubmitSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Obx(() {
            final busy = controller.loading.value;

            return SizedBox(
              width: 260,
              height: 44,
              child: ElevatedButton(
                onPressed: busy ? null : controller.submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: busy
                    ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
                    : const Text("Get Recommendations" , textAlign: TextAlign.center),
              ),
            );
          }),
        ),

        const SizedBox(height: 8),

        TextButton.icon(
          onPressed: () {

            Get.toNamed(Routes.history);
          },
          icon: const Icon(Icons.history),
          label: const Text("View History"),
        ),

      ],
    );
  }
}


