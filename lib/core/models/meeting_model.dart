import 'package:hive/hive.dart';

part 'meeting_model.g.dart';

@HiveType(typeId: 1)
class MeetingModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String clientId;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final DateTime startDateTime;

  @HiveField(4)
  final int durationMinutes;

  @HiveField(5)
  final String meetingType;

  @HiveField(6)
  final String? locationOrLink;

  @HiveField(7)
  final String? notes;

  @HiveField(8)
  final DateTime createdAt;

  @HiveField(9)
  final DateTime updatedAt;

  MeetingModel({
    required this.id,
    required this.clientId,
    required this.title,
    required this.startDateTime,
    this.durationMinutes = 30,
    required this.meetingType,
    this.locationOrLink,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  MeetingModel copyWith({
    String? id,
    String? clientId,
    String? title,
    DateTime? startDateTime,
    int? durationMinutes,
    String? meetingType,
    String? locationOrLink,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MeetingModel(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      title: title ?? this.title,
      startDateTime: startDateTime ?? this.startDateTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      meetingType: meetingType ?? this.meetingType,
      locationOrLink: locationOrLink ?? this.locationOrLink,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  DateTime get endDateTime =>
      startDateTime.add(Duration(minutes: durationMinutes));

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientId': clientId,
      'title': title,
      'startDateTime': startDateTime.toIso8601String(),
      'durationMinutes': durationMinutes,
      'meetingType': meetingType,
      'locationOrLink': locationOrLink,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory MeetingModel.fromJson(Map<String, dynamic> json) {
    return MeetingModel(
      id: json['id'] as String,
      clientId: json['clientId'] as String,
      title: json['title'] as String,
      startDateTime: DateTime.parse(json['startDateTime'] as String),
      durationMinutes: json['durationMinutes'] as int? ?? 30,
      meetingType: json['meetingType'] as String,
      locationOrLink: json['locationOrLink'] as String?,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
