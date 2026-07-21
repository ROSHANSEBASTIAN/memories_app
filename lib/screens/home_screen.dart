import 'package:flutter/material.dart';
import 'create_memory_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'my_memories_screen.dart';
import '../models/memory_model.dart';
import '../widgets/memory_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Memory>('memories');

    return Scaffold(
      appBar: AppBar(title: const Text("Memory Album")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Capture and organize your precious moments",
              style: TextStyle(color: Colors.grey, fontSize: 17),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text("Create Memory"),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CreateMemoryScreen()),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.book_online_outlined),
                label: const Text("Visit Memories"),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MyMemoriesScreen()),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ValueListenableBuilder(
              valueListenable: box.listenable(),
              builder: (context, Box<Memory> memories, _) {
                if (memories.isEmpty) {
                  return const Center(child: Text("No memories yet."));
                }

                final latest = memories.values
                    .toList()
                    .reversed
                    .take(2)
                    .toList();

                return Column(
                  children: latest
                      .map((memory) => MemoryCard(memory: memory))
                      .toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
