import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class Recipe extends HiveObject {
  @HiveField(0)
  final String title;

  @HiveField(1)
  final String imagePath;

  Recipe({required this.title, required this.imagePath});
}
