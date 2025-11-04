import 'package:hive/hive.dart';
import 'modals/recipe_modal.dart';

class RecipeAdapter extends TypeAdapter<Recipe> {
  @override
  final int typeId = 0; // Must match @HiveType(typeId: 0) in recipe.dart

  @override
  Recipe read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Recipe(
      title: fields[0] as String,
      imagePath: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Recipe obj) {
    writer
      ..writeByte(2) // Number of fields (title and imagePath)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.imagePath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is RecipeAdapter &&
              runtimeType == other.runtimeType &&
              typeId == other.typeId;
}