// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blocked_app.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BlockedAppAdapter extends TypeAdapter<BlockedApp> {
  @override
  final int typeId = 0;

  @override
  BlockedApp read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BlockedApp(
      packageName: fields[0] as String,
      appName: fields[1] as String,
      dailyLimitSeconds: fields[2] as int,
      usageSeconds: fields[3] as int,
      isBlocked: fields[4] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, BlockedApp obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.packageName)
      ..writeByte(1)
      ..write(obj.appName)
      ..writeByte(2)
      ..write(obj.dailyLimitSeconds)
      ..writeByte(3)
      ..write(obj.usageSeconds)
      ..writeByte(4)
      ..write(obj.isBlocked);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BlockedAppAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
