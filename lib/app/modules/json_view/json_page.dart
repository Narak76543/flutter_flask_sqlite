import 'package:career_app/const/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class JsonPage extends StatefulWidget {
  const JsonPage({super.key});

  @override
  State<JsonPage> createState() => _JsonPageState();
}

class _JsonPageState extends State<JsonPage> {
  final files = const [
    ("facts.json", "assets/json/facts.json"),
    ("rules.json", "assets/json/rules.json"),
    ("taxomony.json", "assets/json/taxomony.json"),
  ];

  int selected = 0;
  String content = "";
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadSelected();
  }

  Future<void> _loadSelected() async {
    setState(() => loading = true);
    final text = await rootBundle.loadString(files[selected].$2);
    setState(() {
      content = text;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Row(
        children: [

          Text("JSON Files" , style: TextStyle(color: kPrimaryColor),
          ),
        ],
      )),
      body: Column(
        children: [
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: List.generate(files.length, (i) {
                final isSelected = i == selected;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ChoiceChip(
                    // backgroundColor: kPrimaryColor,
                    selected: isSelected,
                    label: Text(files[i].$1),
                    onSelected: (_) async {
                      selected = i;
                      await _loadSelected();
                    },
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : Container(
              width: double.infinity,
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F9FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE6ECEE)),
              ),
              child: SingleChildScrollView(
                child: SelectableText(
                  content,
                  style: const TextStyle(fontFamily:"monospace" ,fontSize: 12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
