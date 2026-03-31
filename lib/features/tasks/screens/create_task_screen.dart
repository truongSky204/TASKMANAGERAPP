import 'package:flutter/material.dart';

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({super.key});

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  String priority = "Medium";
  String category = "Design Project";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,

        leading: TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("Cancel"),
        ),

        title: const Text("New Task", style: TextStyle(color: Colors.black)),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            /// TITLE INPUT
            TextField(
              controller: titleController,

              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),

              decoration: const InputDecoration(
                hintText: "What needs to be done?",
                border: InputBorder.none,
              ),
            ),

            const SizedBox(height: 10),

            /// DESCRIPTION
            TextField(
              controller: descController,
              maxLines: 3,

              decoration: const InputDecoration(
                hintText: "Add details about this task...",
                border: InputBorder.none,
              ),
            ),

            const SizedBox(height: 20),

            /// OPTIONS CARD
            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),

                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black.withOpacity(.05),
                  ),
                ],
              ),

              child: Column(
                children: [
                  optionTile(
                    icon: Icons.calendar_today,
                    color: Colors.blue,
                    title: "DUE DATE",
                    value:
                        "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                    onTap: pickDate,
                  ),

                  const Divider(),

                  optionTile(
                    icon: Icons.flag,
                    color: Colors.orange,
                    title: "PRIORITY",
                    value: priority,
                    onTap: pickPriority,
                  ),

                  const Divider(),

                  optionTile(
                    icon: Icons.folder,
                    color: Colors.purple,
                    title: "CATEGORY",
                    value: category,
                    onTap: pickCategory,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// ATTACHMENT
            TextButton.icon(
              onPressed: () {},

              icon: const Icon(Icons.attach_file),

              label: const Text(
                "Add Attachment",
                style: TextStyle(fontSize: 16),
              ),
            ),

            const Spacer(),

            /// SAVE BUTTON
            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.check),

                label: const Text("Save Task", style: TextStyle(fontSize: 16)),

                onPressed: saveTask,

                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// OPTION TILE
  Widget optionTile({
    required IconData icon,
    required Color color,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,

      leading: CircleAvatar(
        backgroundColor: color.withOpacity(.1),
        child: Icon(icon, color: color),
      ),

      title: Text(
        title,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),

      subtitle: Text(
        value,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),

      trailing: const Icon(Icons.chevron_right),
    );
  }

  /// DATE PICKER
  void pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  /// PRIORITY PICKER
  void pickPriority() {
    showModalBottomSheet(
      context: context,

      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text("Low"),
              onTap: () {
                setState(() => priority = "Low");
                Navigator.pop(context);
              },
            ),

            ListTile(
              title: const Text("Medium"),
              onTap: () {
                setState(() => priority = "Medium");
                Navigator.pop(context);
              },
            ),

            ListTile(
              title: const Text("High"),
              onTap: () {
                setState(() => priority = "High");
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  /// CATEGORY PICKER
  void pickCategory() {
    showModalBottomSheet(
      context: context,

      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text("Design Project"),
              onTap: () {
                setState(() => category = "Design Project");
                Navigator.pop(context);
              },
            ),

            ListTile(
              title: const Text("Work"),
              onTap: () {
                setState(() => category = "Work");
                Navigator.pop(context);
              },
            ),

            ListTile(
              title: const Text("Personal"),
              onTap: () {
                setState(() => category = "Personal");
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  /// SAVE TASK
  void saveTask() {
    if (titleController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please enter task title")));

      return;
    }

    Navigator.pop(context);
  }
}
