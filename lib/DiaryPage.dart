import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class DiaryPage extends StatefulWidget {
  @override
  _DiaryPageState createState() => _DiaryPageState();
}

class _DiaryPageState extends State<DiaryPage> {
  TextEditingController diaryController = TextEditingController();
  TextEditingController searchController = TextEditingController();

  List<Map<String, String>> diaryEntries = [];
  List<Map<String, String>> filteredEntries = [];

  // ----------------------------------------------------------
  // LOAD SAVED ENTRIES
  // ----------------------------------------------------------
  @override
  void initState() {
    super.initState();
    loadEntries();

    searchController.addListener(() {
      filterEntries();
    });
  }

  // ----------------------------------------------------------
  // SAVE ENTRIES TO LOCAL STORAGE
  // ----------------------------------------------------------
  Future<void> saveToLocalStorage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String data = jsonEncode(diaryEntries);
    await prefs.setString("myDiaryData", data);
  }

  // ----------------------------------------------------------
  // LOAD ENTRIES
  // ----------------------------------------------------------
  Future<void> loadEntries() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("myDiaryData");

    if (data != null) {
      List decoded = jsonDecode(data);
      diaryEntries = decoded.map((e) => Map<String, String>.from(e)).toList();
      filteredEntries = List.from(diaryEntries);
      setState(() {});
    }
  }

  // ----------------------------------------------------------
  // FILTER SEARCH RESULTS
  // ----------------------------------------------------------
  void filterEntries() {
    String query = searchController.text.trim().toLowerCase();

    setState(() {
      filteredEntries = diaryEntries.where((entry) {
        return entry["text"]!.toLowerCase().contains(query);
      }).toList();
    });
  }

  // ----------------------------------------------------------
  // SAVE NEW ENTRY
  // ----------------------------------------------------------
  void saveEntry() {
    if (diaryController.text.trim().isEmpty) return;

    String time = DateFormat('dd MMM yyyy • hh:mm a').format(DateTime.now());

    setState(() {
      diaryEntries.insert(0, {
        "time": time,
        "text": diaryController.text.trim(),
      });

      filterEntries();
      saveToLocalStorage();
    });

    diaryController.clear();
  }

  // ----------------------------------------------------------
  // DELETE ENTRY
  // ----------------------------------------------------------
  void deleteEntry(int index) {
    setState(() {
      diaryEntries.removeAt(index);
      filterEntries();
      saveToLocalStorage();
    });
  }

  // ----------------------------------------------------------
  // EDIT ENTRY
  // ----------------------------------------------------------
  void editEntry(int index) {
    TextEditingController editController =
        TextEditingController(text: diaryEntries[index]["text"]);

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: Colors.teal.shade900,
          title: const Text("Edit Entry",
              style: TextStyle(color: Colors.white)),
          content: TextField(
            controller: editController,
            maxLines: 4,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Update text",
              hintStyle: TextStyle(color: Colors.white54),
            ),
          ),
          actions: [
            TextButton(
              child: const Text("Cancel",
                  style: TextStyle(color: Colors.white70)),
              onPressed: () => Navigator.pop(context),
            ),
            TextButton(
              child:
                  const Text("Save", style: TextStyle(color: Colors.greenAccent)),
              onPressed: () {
                setState(() {
                  diaryEntries[index]["text"] =
                      editController.text.trim().isEmpty
                          ? diaryEntries[index]["text"]!
                          : editController.text.trim();

                  filterEntries();
                  saveToLocalStorage();
                });

                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  // ----------------------------------------------------------
  // UI
  // ----------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF004f4f),

      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        title: const Text("My Diary"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () {
              setState(() {
                diaryEntries.clear();
                filteredEntries.clear();
                saveToLocalStorage();
              });
            },
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // ----------------------------- SEARCH BAR -----------------------------
            TextField(
              controller: searchController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                hintText: "Search diary...",
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Colors.white.withOpacity(0.20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 14),

            // ----------------------------- WRITE AREA -----------------------------
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white30),
              ),
              child: TextField(
                controller: diaryController,
                maxLines: 4,
                style: const TextStyle(color: Colors.white, fontSize: 18),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Write your thoughts...",
                  hintStyle: TextStyle(color: Colors.white54),
                ),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: saveEntry,
              child: const Text(
                "Save Entry",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 20),

            // ----------------------- SHOW ALL ENTRIES -----------------------
            Expanded(
              child: ListView.builder(
                itemCount: filteredEntries.length,
                itemBuilder: (context, index) {
                  final actualIndex =
                      diaryEntries.indexOf(filteredEntries[index]);

                  return AnimatedOpacity(
                    duration: const Duration(milliseconds: 300),
                    opacity: 1,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.white30),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            filteredEntries[index]["time"]!,
                            style: const TextStyle(
                              color: Colors.yellowAccent,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            filteredEntries[index]["text"]!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              height: 1.4,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                child: const Text("✏ Edit",
                                    style:
                                        TextStyle(color: Colors.greenAccent)),
                                onPressed: () => editEntry(actualIndex),
                              ),
                              const SizedBox(width: 10),
                              TextButton(
                                child: const Text("🗑 Delete",
                                    style: TextStyle(color: Colors.redAccent)),
                                onPressed: () => deleteEntry(actualIndex),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
