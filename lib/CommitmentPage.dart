import 'package:flutter/material.dart';

class CommitmentPage extends StatefulWidget {
  @override
  _CommitmentPageState createState() => _CommitmentPageState();
}

class _CommitmentPageState extends State<CommitmentPage>
    with SingleTickerProviderStateMixin {
  List<String> commitments = [
    "Wake up @ 4.29 AM.",
    "Study Flutter and AI.",
    "Exercise.",
    "Guitar Play.",
    "Swimming.",
    "Listen Motivational Speech.",
    "Meditation.",
    "Office Work.",
    "Work on Youtube Channel",
    "Daily Expense calculation.",
    "Next Day plan.",
    "Diary.",
    "30 mins Digital free thinking.",
    "No phone (11 AM to 8 PM).",
    "Read Book before sleep.",
    "Raisa School pick up.",
    "Future plan.",
  ];

  // FIXED → Growable lists
  late List<bool> isChecked;
  late List<bool> isExpanded;

  @override
  void initState() {
    super.initState();

    // Using generate → automatically growable
    isChecked = List<bool>.generate(commitments.length, (_) => false);
    isExpanded = List<bool>.generate(commitments.length, (_) => false);
  }

  // ==================== EDIT ======================
  void editText(int index) {
    final controller = TextEditingController(text: commitments[index]);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Edit Commitment"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
              border: OutlineInputBorder(), hintText: "Update text"),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() {
                  commitments[index] = controller.text.trim();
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

  // ==================== ADD NEW ======================
  void addCommitment() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Add New Commitment"),
        content: TextField(
          controller: controller,
          maxLines: 2,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Enter commitment",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() {
                  commitments.add(controller.text.trim());
                  isChecked.add(false);     // Works now
                  isExpanded.add(false);    // Works now
                });
              }
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"))
        ],
      ),
    );
  }

  // ==================== DELETE ======================
  void deleteCommitment(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Delete Commitment"),
        content: const Text("Are you sure you want to delete this item?"),
        actions: [
          TextButton(
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
            onPressed: () {
              setState(() {
                commitments.removeAt(index);
                isChecked.removeAt(index);
                isExpanded.removeAt(index);
              });
              Navigator.pop(context);
            },
          ),
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  double get progress =>
      commitments.isEmpty ? 0 : isChecked.where((e) => e).length / commitments.length;

  // ==================== UI ======================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade900,

      appBar: AppBar(
        title: const Text(
          "My Daily Commitment",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        backgroundColor: Colors.blue.shade900,
        elevation: 8,
        shadowColor: Colors.black54,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 12,
                backgroundColor: Colors.white24,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.greenAccent),
              ),
            ),

            const SizedBox(height: 15),

            Column(
              children: List.generate(commitments.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.only(bottom: 5),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.shade600,
                        Colors.blue.shade900,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 6)),
                      BoxShadow(
                          color: Colors.blueAccent.withOpacity(0.2),
                          blurRadius: 18,
                          offset: const Offset(0, -2)),
                    ],
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Checkbox(
                          value: isChecked[index],
                          onChanged: (v) {
                            setState(() {
                              isChecked[index] = v ?? false;
                            });
                          },
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                        ),

                        title: Text(
                          "${index + 1}. ${commitments[index]}",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            decoration: isChecked[index]
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                                icon: const Icon(Icons.edit, color: Colors.white),
                                onPressed: () => editText(index)),
                            IconButton(
                                icon: const Icon(Icons.delete, color: Colors.redAccent),
                                onPressed: () => deleteCommitment(index)),
                            IconButton(
                              icon: Icon(
                                isExpanded[index]
                                    ? Icons.expand_less
                                    : Icons.expand_more,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                setState(() {
                                  isExpanded[index] = !isExpanded[index];
                                });
                              },
                            ),
                          ],
                        ),
                      ),

                      AnimatedSize(
                        duration: const Duration(milliseconds: 250),
                        child: isExpanded[index]
                            ? Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Text(
                                  "- Details about: ${commitments[index]}",
                                  style: const TextStyle(
                                      color: Colors.white70, height: 1.4),
                                ),
                              )
                            : const SizedBox(),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.greenAccent.shade400,
        child: const Icon(Icons.add, size: 30),
        onPressed: addCommitment,
      ),
    );
  }
}
