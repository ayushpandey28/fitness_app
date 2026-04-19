import 'package:flutter/material.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  List<Map<String, dynamic>> activities = [];

  void addActivity() {
    TextEditingController name = TextEditingController();
    TextEditingController duration = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Activity"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Activity")),
            TextField(controller: duration, decoration: const InputDecoration(labelText: "Duration")),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              setState(() {
                activities.add({
                  "name": name.text,
                  "duration": duration.text,
                  "done": false
                });
              });
              Navigator.pop(context);
            },
            child: const Text("Add"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: activities.isEmpty
          ? const Center(child: Text("No Activities"))
          : ListView.builder(
              itemCount: activities.length,
              itemBuilder: (_, i) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      activities[i]["done"] = !activities[i]["done"];
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: activities[i]["done"]
                          ? Colors.green[200]
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.directions_run),
                      title: Text(activities[i]["name"]),
                      subtitle: Text("Duration: ${activities[i]["duration"]} min"),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: addActivity,
        child: const Icon(Icons.add),
      ),
    );
  }
}