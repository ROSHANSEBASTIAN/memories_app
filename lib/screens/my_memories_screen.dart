import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/memory_model.dart';
import '../widgets/memory_card.dart';

class MyMemoriesScreen extends StatelessWidget {
  const MyMemoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Memory>('memories');

    return Scaffold(
      appBar: AppBar(title: const Text("My Memories")),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<Memory> memories, _) {
          if (memories.isEmpty) {
            return const Center(child: Text("No memories found."));
          }

          final list = memories.values.toList().reversed.toList();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (context, index) => MemoryCard(memory: list[index]),
          );
        },
      ),
    );
  }
}
