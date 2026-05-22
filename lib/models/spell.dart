import 'package:hive/hive.dart';

part 'spell.g.dart';

@HiveType(typeId: 0)
class Spell {
  @HiveField(0)
  final int index;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String description;

  Spell({
    required this.index,
    required this.name,
    required this.description,
  });

  factory Spell.fromJson(Map<String, dynamic> json) {
    return Spell(
      index: json['index'] ?? 0,
      name: json['spell'] ?? '',
      description: json['use'] ?? '',
    );
  }
  
  // Untuk Hive, kita perlu ID unik
  String get id => index.toString();
}