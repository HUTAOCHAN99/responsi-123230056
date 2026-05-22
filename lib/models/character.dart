import 'package:hive/hive.dart';

part 'character.g.dart';

@HiveType(typeId: 1)
class Character {
  @HiveField(0)
  final int index;
  
  @HiveField(1)
  final String fullName;
  
  @HiveField(2)
  final String? nickname;
  
  @HiveField(3)
  final String? hogwartsHouse;
  
  @HiveField(4)
  final String? interpretedBy;
  
  @HiveField(5)
  final List<dynamic>? children;
  
  @HiveField(6)
  final String? image;
  
  @HiveField(7)
  final String? birthdate;

  Character({
    required this.index,
    required this.fullName,
    this.nickname,
    this.hogwartsHouse,
    this.interpretedBy,
    this.children,
    this.image,
    this.birthdate,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      index: json['index'] ?? 0,
      fullName: json['fullName'] ?? 'Unknown',
      nickname: json['nickname'],
      hogwartsHouse: json['hogwartsHouse'],
      interpretedBy: json['interpretedBy'],
      children: json['children'],
      image: json['image'],
      birthdate: json['birthdate'],
    );
  }

  Map<String, dynamic> toNonNullMap() {
    final map = <String, dynamic>{};
    if (fullName.isNotEmpty) map['Full Name'] = fullName;
    if (nickname != null && nickname!.isNotEmpty) map['Nickname'] = nickname;
    if (hogwartsHouse != null && hogwartsHouse!.isNotEmpty) map['Hogwarts House'] = hogwartsHouse;
    if (interpretedBy != null && interpretedBy!.isNotEmpty) map['Interpreted By'] = interpretedBy;
    if (children != null && children!.isNotEmpty) {
      map['Children'] = (children as List).join(', ');
    }
    if (birthdate != null && birthdate!.isNotEmpty) map['Birthdate'] = birthdate;
    return map;
  }
  
  // Untuk Hive, kita perlu ID unik
  String get id => index.toString();
}