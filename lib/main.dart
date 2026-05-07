import 'package:flutter/material.dart';
import 'package:saepul_application_4/pages/login_page.dart';
import 'package:saepul_application_4/models/quest_model.dart';
import 'package:saepul_application_4/pages/detail_quest_page.dart';
import 'package:saepul_application_4/pages/register_page.dart';
import 'package:saepul_application_4/widgets/chip_widget.dart';
import 'package:saepul_application_4/widgets/header_widget.dart';
import 'package:saepul_application_4/widgets/quest_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Saepul\'s Quest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B0E14),
        primaryColor: const Color(0xFF00FF9F),
      ),
      initialRoute: "/register",
      onGenerateRoute: (datas) {
        if (datas.name == "/login") {
          return MaterialPageRoute(builder: (_) => const LoginPage());
        }
        if (datas.name == "/register") {
          return MaterialPageRoute(builder: (_) => const RegisterPage());
        }

        if (datas.name == "/") {
          if (datas.arguments == null || datas.arguments is! Map) {
            return MaterialPageRoute(builder: (_) => const RegisterPage());
          }

          final args = Map<String, dynamic>.from(datas.arguments as Map);
          return MaterialPageRoute(
            builder: (_) => HomePage(userData: args),
          );
        }

        return MaterialPageRoute(builder: (_) => const RegisterPage());
      },
    );
  }
}


class HomePage extends StatefulWidget {
  final Map<String, dynamic> userData;

  const HomePage({
    super.key,
    required this.userData,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Quest> quests = [
    Quest(
      id: 'q1',
      title: 'Neon District Patrol',
      rank: 'S',
      reward: '500 Credits',
      image: 'https://images.unsplash.com/photo-1605810230434-7631ac76ec81?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
      desc: 'Maintain order in the Neon District. Neutralize any cyber-threats and collect data packets.',
    ),
    Quest(
      id: 'q2',
      title: 'Data Core Retrieval',
      rank: 'A',
      reward: '300 Credits',
      image: 'https://images.unsplash.com/photo-1550745165-9bc0b252726f?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
      desc: 'Infiltrate the secure server room and retrieve the encrypted data core before the system lock.',
    ),
    Quest(
      id: 'q3',
      title: 'Cyber Deck Upgrade',
      rank: 'B',
      reward: '150 Credits',
      image: 'https://images.unsplash.com/photo-1518770660439-4636190af475?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
      desc: 'Gather rare components from the tech wasteland to upgrade your cyber deck capabilities.',
    ),
  ];


  @override
  Widget build(BuildContext context) {
    final String name = widget.userData['name'] ?? 'Unknown';
    final int level = (widget.userData['level'] as int?) ?? 0;
    final String rank = widget.userData['rank'] ?? '-';
    final String role = widget.userData['role'] ?? '-';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Saepul Saban",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF00FF9F),
            letterSpacing: 2,
          ),
        ),
        backgroundColor: const Color(0xFF151921),
        elevation: 10,
        shadowColor: const Color(0xFF00FF9F).withOpacity(0.5),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF151921), Color(0xFF0B0E14)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderWidget(
                name: name,
                role: role,
                level: level,
                rank: rank,
              ),
              const SizedBox(height: 12),
              Row(
                children: const [
                  ChipWidget(
                    warna: Color(0xFFFF007F),
                    icon: Icons.flash_on,
                    label: 'PWR:',
                    value: 100,
                  ),
                  SizedBox(width: 12),
                  ChipWidget(
                    warna: Color(0xFF7000FF),
                    icon: Icons.memory,
                    label: 'RAM:',
                    value: 99,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'ACTIVE MISSIONS',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white54,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.separated(
                  itemCount: quests.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final quest = quests[index];
                    return QuestWidget(
                      quest: quest,
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => DetailQuestPage(quest: quest)),
                        );
                        if (mounted) {
                          setState(() {});
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}