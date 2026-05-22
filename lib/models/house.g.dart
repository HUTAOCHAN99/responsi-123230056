// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'house.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HouseAdapter extends TypeAdapter<House> {
  @override
  final int typeId = 1;

  @override
  House read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return House(
      house: fields[0] as String,
      founder: fields[1] as String,
      animal: fields[2] as String,
      element: fields[3] as String,
      ghost: fields[4] as String,
      commonRoom: fields[5] as String,
      emoji: fields[6] as String,
      checked: fields[7] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, House obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.house)
      ..writeByte(1)
      ..write(obj.founder)
      ..writeByte(2)
      ..write(obj.animal)
      ..writeByte(3)
      ..write(obj.element)
      ..writeByte(4)
      ..write(obj.ghost)
      ..writeByte(5)
      ..write(obj.commonRoom)
      ..writeByte(6)
      ..write(obj.emoji)
      ..writeByte(7)
      ..write(obj.checked);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HouseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
