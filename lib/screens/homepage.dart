import 'package:flutter/material.dart';
import '../widgets/circle_button.dart';
import '../widgets/summary_card.dart';
import '../widgets/add_quest.dart';
import '../objects/quest.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Empty list of quests
  final List<Quest> quests = [];

  void _addNewQuest() async {
    final newQuest = await showDialog<Map<String, dynamic>?>(
      context: context,
      builder: (_) => const AddQuestDialog(),
    );

    if (newQuest != null) {
      setState(() {
        final Color questColor = newQuest['color'];
        final IconData questIcon = newQuest['icon'];

        quests.add(
          Quest(
            questId: DateTime.now().toString(),
            questName: newQuest['label'],
            questDescription: newQuest['description'],
            goals: [],
            color: questColor,
            icon: questIcon,
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Hello, User! 👋",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),

              // Scrollable Circles
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    CircleButton(
                      icon: Icons.add,
                      label: "Create",
                      color: Colors.white,
                      onTap: _addNewQuest,
                    ),
                    ...quests.map(
                      (quest) => CircleButton(
                        icon: quest.icon,
                        label: quest.questName,
                        color: quest.color,
                        onTap: () {
                          // Handle quest tap
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Summary List
              Expanded(
                child:
                    quests.isEmpty
                        ? const Center(
                          child: Text(
                            "No quests yet. Tap 'Create' to add one!",
                            style: TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                        )
                        : ListView(
                          children:
                              quests.map((quest) {
                                return SummaryCard(
                                  title: quest.questName,
                                  description: quest.questDescription,
                                    color: quest.color,
                                  onTap: () {
                                    // Handle summary card tap
                                  },
                                );
                              }).toList(),
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
