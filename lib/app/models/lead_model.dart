import 'package:cloud_firestore/cloud_firestore.dart';

class LeadModel {
  final String id;
  final String name;
  final String qualification;
  final String yearOfPassing;
  final String phone;
  final String location;
  final String course;
  final String source;
  final String followUp;
  final String assignedTo;
  final String detailsSent;
  final DateTime createdAt;
  final DateTime? rescheduleDate;

  LeadModel({
    required this.id,
    required this.name,
    required this.qualification,
    required this.yearOfPassing,
    required this.phone,
    required this.location,
    required this.course,
    required this.source,
    required this.followUp,
    required this.assignedTo,
    required this.detailsSent,
    required this.createdAt,
    this.rescheduleDate,
  });

  factory LeadModel.fromMap(String id, Map<String, dynamic> data) {
    return LeadModel(
      id: id,
      name: data['name'] ?? '',
      qualification: data['qualification'] ?? '',
      yearOfPassing: data['yearOfPassing'] ?? '',
      phone: data['phone'] ?? '',
      location: data['location'] ?? '',
      course: data['course'] ?? '',
      source: data['source'] ?? '',
      followUp: data['followUp'] ?? '',
      assignedTo: data['assignedTo'] ?? '',
      detailsSent: data['detailsSent'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      rescheduleDate: data['rescheduleDate'] != null
          ? (data['rescheduleDate'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'qualification': qualification,
      'yearOfPassing': yearOfPassing,
      'phone': phone,
      'location': location,
      'course': course,
      'source': source,
      'followUp': followUp,
      'assignedTo': assignedTo,
      'detailsSent': detailsSent,
      'createdAt': createdAt,
      'rescheduleDate': rescheduleDate,
    };
  }
}
