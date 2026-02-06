// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AppSettingsAdapter extends TypeAdapter<AppSettings> {
  @override
  final int typeId = 1;

  @override
  AppSettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AppSettings(
      language: fields[0] as String,
      precision: fields[1] as int,
      angleUnitIndex: fields[2] as int,
      themeModeIndex: fields[3] as int,
      soundEnabled: fields[4] as bool,
      hapticEnabled: fields[5] as bool,
      showAlternativeForms: fields[6] as bool,
      examinationModeEnabled: fields[7] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, AppSettings obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.language)
      ..writeByte(1)
      ..write(obj.precision)
      ..writeByte(2)
      ..write(obj.angleUnitIndex)
      ..writeByte(3)
      ..write(obj.themeModeIndex)
      ..writeByte(4)
      ..write(obj.soundEnabled)
      ..writeByte(5)
      ..write(obj.hapticEnabled)
      ..writeByte(6)
      ..write(obj.showAlternativeForms)
      ..writeByte(7)
      ..write(obj.examinationModeEnabled);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppSettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
