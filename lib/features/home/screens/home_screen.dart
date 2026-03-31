import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> tasks = [
    {
      "title": "Design System Review",
      "time": "10:00 AM",
      "color": Colors.red,
      "done": false,
    },
    {
      "title": "Client Meeting",
      "time": "02:30 PM",
      "color": Colors.orange,
      "done": false,
    },
    {
      "title": "Update Jira Tickets",
      "time": "04:00 PM",
      "color": Colors.blue,
      "done": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    int completed = tasks.where((t) => t["done"]).length;
    int pending = tasks.length - completed;
    double progress = tasks.isEmpty ? 0 : completed / tasks.length;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blue,
        icon: const Icon(Icons.add),
        label: const Text("New Task"),
        onPressed: () {},
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                /// HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Xin chào, Trường 👋",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          "Let's be productive today.",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),

                    const CircleAvatar(
                      radius: 22,
                      backgroundColor: Color(0xFFE7CFA7),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                /// TOTAL TASK CARD
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xff3A7BD5), Color(0xff2A6EDB)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 20,
                        color: Colors.blue.withOpacity(0.3),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "Total Tasks",
                            style: TextStyle(color: Colors.white),
                          ),

                          Icon(Icons.list_alt, color: Colors.white),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "${tasks.length}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      /// Animated Progress
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: progress),
                        duration: const Duration(milliseconds: 800),

                        builder: (context, value, child) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: value,
                              minHeight: 6,
                              backgroundColor: Colors.white24,
                              valueColor: const AlwaysStoppedAnimation(
                                Colors.white,
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "${(progress * 100).toInt()}% completion rate",
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// COMPLETED + PENDING
                Row(
                  children: [
                    Expanded(
                      child: statCard(
                        icon: Icons.check_circle,
                        color: Colors.green,
                        value: completed,
                        label: "Completed",
                        bg: const Color(0xffE7F4EA),
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: statCard(
                        icon: Icons.access_time,
                        color: Colors.deepOrange,
                        value: pending,
                        label: "Pending",
                        bg: const Color(0xffF6EFE6),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                /// NEAR DEADLINE HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Near Deadline",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("View All →", style: TextStyle(color: Colors.blue)),
                  ],
                ),

                const SizedBox(height: 16),

                /// TASK LIST
                ...tasks.asMap().entries.map((entry) {
                  int index = entry.key;
                  var task = entry.value;

                  return taskCard(index, task);
                }).toList(),

                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// STAT CARD
  Widget statCard({
    required IconData icon,
    required Color color,
    required int value,
    required String label,
    required Color bg,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),

          const SizedBox(height: 10),

          Text(
            "$value",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          Text(label),
        ],
      ),
    );
  }

  /// TASK CARD
  Widget taskCard(int index, Map<String, dynamic> task) {
    return Dismissible(
      key: Key(task["title"]),

      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),

      onDismissed: (_) {
        setState(() {
          tasks.removeAt(index);
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),

        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: task["done"] ? Colors.green.shade50 : Colors.white,

          borderRadius: BorderRadius.circular(16),

          boxShadow: [
            BoxShadow(blurRadius: 10, color: Colors.black.withOpacity(0.05)),
          ],
        ),

        child: Row(
          children: [
            Checkbox(
              value: task["done"],
              onChanged: (v) {
                setState(() {
                  task["done"] = v;
                });
              },
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task["title"],
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        task["time"],
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            CircleAvatar(
              backgroundColor: task["color"].withOpacity(0.15),
              child: Icon(Icons.flag, color: task["color"]),
            ),
          ],
        ),
      ),
    );
  }
}
