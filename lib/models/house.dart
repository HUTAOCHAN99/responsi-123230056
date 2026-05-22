import 'package:hive/hive.dart';

part 'house.g.dart';

@HiveType(typeId: 1)
class House {
  @HiveField(0)
  final String house;

  @HiveField(1)
  final String founder;

  @HiveField(2)
  final String animal;

  @HiveField(3)
  final String element;

  @HiveField(4)
  final String ghost;

  @HiveField(5)
  final String commonRoom;
  @HiveField(6)
  final String emoji;
  @HiveField(7)
  bool checked;

  House({
    required this.house,
    required this.founder,
    required this.animal,
    required this.element,
    required this.ghost,
    required this.commonRoom,
    required this.emoji,
    required this.checked,
  });

  factory House.fromJson(Map<String, dynamic> json) {
    return House(
      house: json['house'] ?? 'Unknown',
      founder: json['founder'] ?? 'Unknown',
      animal: json['animal'] ?? 'Unknown',
      element: json['element'] ?? 'Unknown',
      ghost: json['ghost'] ?? 'Unknown',
      commonRoom: json['common_room'] ?? 'Unknown',
      emoji: json['emoji'] ?? '🏰',
      checked: false,
    );
  }

  Object? get name => null;

  bool? get isFavorite => null;

  bool? get isChecked => null;

  set isChecked(bool isChecked) {}

  set isFavorite(bool isFavorite) {}
}
