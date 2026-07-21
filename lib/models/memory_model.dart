import 'package:hive/hive.dart';

part 'memory_model.g.dart';

@HiveType(typeId: 0)
class Memory extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String description;

  @HiveField(2)
  String location;

  @HiveField(3)
  String date;

  @HiveField(4)
  String? imagePath;

  Memory({
    required this.name,
    required this.description,
    required this.location,
    required this.date,
    this.imagePath,
  });
}
