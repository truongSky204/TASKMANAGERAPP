import 'package:flutter/material.dart';
import 'create_task_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  int filterIndex = 0;

  final filters = ["All", "To Do", "In Progress", "Done"];

  List<Map<String, dynamic>> tasks = [
    {
      "title": "Review Q3 Report",
      "time": "Today, 5:00 PM",
      "priority": Colors.red,
      "status": "todo",
    },

    {
      "title": "Email Marketing Team",
      "time": "Tomorrow, 10:00 AM",
      "priority": Colors.orange,
      "status": "progress",
    },

    {
      "title": "Design System Sync",
      "time": "Oct 24, 2:00 PM",
      "priority": Colors.green,
      "status": "todo",
    },

    {
      "title": "Buy Groceries",
      "time": "Oct 25, All day",
      "priority": Colors.green,
      "status": "todo",
    },

    {
      "title": "Monthly Expenses",
      "time": "Yesterday",
      "priority": Colors.grey,
      "status": "done",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateTaskScreen()),
          );
        },
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Tasks",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  CircleAvatar(
                    backgroundColor: Colors.blue.withOpacity(.1),
                    child: const Icon(Icons.add, color: Colors.blue),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// SEARCH
              TextField(
                decoration: InputDecoration(
                  hintText: "Search tasks...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// FILTER
              SizedBox(
                height: 36,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: filters.length,

                  itemBuilder: (context, index) {
                    bool active = filterIndex == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          filterIndex = index;
                        });
                      },

                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),

                        decoration: BoxDecoration(
                          color: active ? Colors.blue : Colors.grey.shade200,

                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Text(
                          filters[index],
                          style: TextStyle(
                            color: active ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "TODAY",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: ListView.builder(
                  itemCount: tasks.length,

                  itemBuilder: (context, index) {
                    final task = tasks[index];

                    return taskItem(index, task);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget taskItem(int index, Map task) {
    bool done = task["status"] == "done";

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
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(blurRadius: 10, color: Colors.black.withOpacity(.05)),
          ],
        ),

        child: Row(
          children: [
            Checkbox(
              value: done,

              onChanged: (v) {
                setState(() {
                  task["status"] = v! ? "done" : "todo";
                });
              },
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        task["title"],
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          decoration: done ? TextDecoration.lineThrough : null,
                        ),
                      ),

                      const SizedBox(width: 8),

                      if (task["priority"] == Colors.red)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),

                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(.1),
                            borderRadius: BorderRadius.circular(6),
                          ),

                          child: const Text(
                            "URGENT",
                            style: TextStyle(color: Colors.red, fontSize: 10),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Text(
                    task["time"],
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            CircleAvatar(radius: 6, backgroundColor: task["priority"]),
          ],
        ),
      ),
    );
  }
}
