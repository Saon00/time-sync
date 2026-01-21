// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MeetingModelAdapter extends TypeAdapter<MeetingModel> {
  @override
  final int typeId = 1;

  @override
  MeetingModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MeetingModel(
      id: fields[0] as String,
      clientId: fields[1] as String,
      title: fields[2] as String,
      startDateTime: fields[3] as DateTime,
      durationMinutes: fields[4] as int,
      meetingType: fields[5] as String,
      locationOrLink: fields[6] as String?,
      notes: fields[7] as String?,
      createdAt: fields[8] as DateTime,
      updatedAt: fields[9] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, MeetingModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.clientId)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.startDateTime)
      ..writeByte(4)
      ..write(obj.durationMinutes)
      ..writeByte(5)
      ..write(obj.meetingType)
      ..writeByte(6)
      ..write(obj.locationOrLink)
      ..writeByte(7)
      ..write(obj.notes)
      ..writeByte(8)
      ..write(obj.createdAt)
      ..writeByte(9)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MeetingModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
