import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/memory_model.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(MemoryAdapter());
  await Hive.openBox<Memory>('memories');

  runApp(const MemoryAlbumApp()); // no change
}

class MemoryAlbumApp extends StatelessWidget {
  const MemoryAlbumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Memory Album',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false, // no change
    );
  }
}
