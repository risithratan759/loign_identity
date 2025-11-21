import 'package:flutter/material.dart';

class GoalsPage extends StatefulWidget {
  @override
  _GoalsPageState createState() => _GoalsPageState();
}

class _GoalsPageState extends State<GoalsPage>
    with SingleTickerProviderStateMixin {
  List<String> goals = [
    "Master Communication.",
    "Work on Flutter and AI.",
    "1 billion subscribers on my YouTube channel 'Positive Believe'.",
    "Start my company 'R & M'.",
    "Win gold medals in underwater fin swimming @ national level.",
    "Visit different countries every year.",
    "Become an expert guitarist.",
    "Build my own business at Jhargram (swimming pool, banquet hall, resort, sports shop).",
    "Give my daughter the best future.",
    "Become MP at age 45.",
  ];

  // Add new goal
  void addGoal() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add New Goal"),
        content: TextField(
          controller: controller,
          maxLines: 2,
          decoration: const InputDecoration(
            hintText: "Enter new goal",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() {
                  goals.add(controller.text.trim());
                });
              }
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          )
        ],
      ),
    );
  }

  // Edit goal
  void editGoal(int index) {
    TextEditingController controller =
        TextEditingController(text: goals[index]);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Goal"),
        content: TextField(
          controller: controller,
          maxLines: 2,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() {
                  goals[index] = controller.text.trim();
                });
              }
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
        ],
      ),
    );
  }

  // Delete goal
  void deleteGoal(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Goal"),
        content: const Text("Are you sure you want to delete this goal?"),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                goals.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text("Yes, Delete", style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade900,
      appBar: AppBar(
        title: const Text("My Goals"),
        backgroundColor: Colors.blue.shade900,
        actions: [
          IconButton(
              onPressed: addGoal,
              icon: const Icon(Icons.add_circle, size: 30, color: Colors.white))
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: ListView.builder(
          itemCount: goals.length,
          itemBuilder: (context, index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              margin: const EdgeInsets.symmetric(vertical: 10),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade400, Colors.blue.shade800],
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                      color: Colors.black54,
                      blurRadius: 7,
                      offset: Offset(0, 4))
                ],
              ),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Serial No.
                  Text(
                    "${index + 1}. ",
                    style: const TextStyle(color: Colors.white, fontSize: 20),
                  ),

                  // Goal text
                  Expanded(
                    child: Text(
                      goals[index],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        height: 1.4,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // Edit
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white),
                    onPressed: () => editGoal(index),
                  ),

                  // Delete
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () => deleteGoal(index),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
