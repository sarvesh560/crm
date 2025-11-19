import 'package:cloud_firestore/cloud_firestore.dart';

class AttendanceModel {
  final String id;
  final String employeeId;
  final String statusWork;
  final bool permission;
  final bool leave;
  final DateTime inDate;
  final DateTime outDate;
  final String inTime;
  final String outTime;
  final String comments;

  AttendanceModel({
    required this.id,
    required this.employeeId,
    required this.statusWork,
    required this.permission,
    required this.leave,
    required this.inDate,
    required this.outDate,
    required this.inTime,
    required this.outTime,
    required this.comments,
  });

  /// Convert to Firestore-compatible map
  Map<String, dynamic> toMap() {
    return {
      'employeeId': employeeId,
      'statusWork': statusWork,
      'permission': permission,
      'leave': leave,
      'inDate': inDate, // Firestore can store DateTime directly
      'outDate': outDate,
      'inTime': inTime,
      'outTime': outTime,
      'comments': comments,
    };
  }

  /// Create model from Firestore map
  factory AttendanceModel.fromMap(Map<String, dynamic> map, [String id = '']) {
    return AttendanceModel(
      id: id,
      employeeId: map['employeeId'] ?? '',
      statusWork: map['statusWork'] ?? '',
      permission: map['permission'] ?? false,
      leave: map['leave'] ?? false,
      inDate: _toDateTime(map['inDate']),
      outDate: _toDateTime(map['outDate']),
      inTime: map['inTime'] ?? '',
      outTime: map['outTime'] ?? '',
      comments: map['comments'] ?? '',
    );
  }

  /// Helper to handle Firestore Timestamps & Strings safely
  static DateTime _toDateTime(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is DateTime) return value;
    if (value is Timestamp) return value.toDate();
    if (value is String) return DateTime.tryParse(value) ?? DateTime.now();
    return DateTime.now();
  }

  AttendanceModel copyWith({
    String? id,
    String? employeeId,
    String? statusWork,
    bool? permission,
    bool? leave,
    DateTime? inDate,
    DateTime? outDate,
    String? inTime,
    String? outTime,
    String? comments,
  }) {
    return AttendanceModel(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      statusWork: statusWork ?? this.statusWork,
      permission: permission ?? this.permission,
      leave: leave ?? this.leave,
      inDate: inDate ?? this.inDate,
      outDate: outDate ?? this.outDate,
      inTime: inTime ?? this.inTime,
      outTime: outTime ?? this.outTime,
      comments: comments ?? this.comments,
    );
  }
}
