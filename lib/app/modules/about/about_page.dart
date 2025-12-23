import 'package:career_app/const/color.dart';
import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Edit these details for your team
    final team = const [
      TeamMember(
        name: "Sarat Narak",
        role: "Flutter Developer",
        email: "naraknorton@email.com",
        image: "assets/ai.gif",
      ),
      TeamMember(
        name: "Chum Phula",
        role: "Backend Developer",
        email: "phula1@email.com",
        image: "assets/ai.gif",
      ),
      TeamMember(
        name: "Ngov MengHai",
        role: "UI/UX Designer",
        email: "igotyou23@email.com",
        image: "assets/ai.gif",
      ),
      TeamMember(
        name: "Sem Visut",
        role: "UI/UX Designer",
        email: "svisut78@email.com",
        image: "assets/ai.gif",
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("About Us")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Our Team",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          ...team.map((m) => TeamCard(member: m)),
          const SizedBox(height: 20),
          const Text(
            "Project",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const Text(
            "Career Recommendation System\nBuilt with Flutter (GetX), Flask API, and SQLite.",
            style: TextStyle(color: Colors.black87),
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              Image.asset("assets/images/frame.png", height: 130),
              Flexible(
                child: Column(
                  children: [
                    Text("Scan here to clone this project "),
                    Text("Or "),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "https://github.com/Narak76543",
                        style: TextStyle(color: kPrimaryColor, fontSize: 15),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class TeamMember {
  final String name;
  final String role;
  final String email;
  final dynamic image;

  const TeamMember({
    required this.name,
    required this.role,
    required this.email,
    required this.image,
  });
}

class TeamCard extends StatelessWidget {
  final TeamMember member;

  const TeamCard({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(member.image),
              radius: 45,
              child: Text(
                member.name.isNotEmpty ? member.name[0].toUpperCase() : "?",
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    member.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: kPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    member.role,
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.email_outlined,
                        size: 16,
                        color: Colors.black54,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          member.email,
                          style: const TextStyle(color: Colors.black87),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
