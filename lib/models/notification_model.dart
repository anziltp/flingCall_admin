import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  final DateTime createdTime;
  final String message;
  final String id;
  final bool delete;
  final List<String> search;
  final List<String> seen;
  final Map<String, dynamic> topic;
  // final String topic;
  final DocumentReference reference;

  NotificationModel({
    required this.reference,
    required this.createdTime,
    required this.message,
    required this.delete,
    required this.search,
    required this.seen,
    required this.id,
    required this.topic,
  });

  NotificationModel copyWith({
    DateTime? createdTime,
    String? message,
    String? id,
    bool? delete,
    List<String>? search,
    List<String>? seen,
    Map<String, dynamic>? topic,
    // String? topic,
    DocumentReference? reference,
  }) {
    return NotificationModel(
      createdTime: createdTime ?? this.createdTime,
      message: message ?? this.message,
      delete: delete ?? this.delete,
      reference: reference ?? this.reference,
      search: search ?? this.search,
      seen: seen ?? this.seen,
      id: id ?? this.id,
      topic: topic ?? this.topic,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'createdTime': createdTime,
      'search': search,
      'delete': delete,
      'reference': reference,
      'message': message,
      'id': id,
      'seen': seen,
      'topic': topic,
    };
  }

  factory NotificationModel.fromMap(dynamic map) {
    return NotificationModel(
        message: map['message'] ?? "",
        id: map['id'] ?? "",
        delete: map['delete'] ?? false,
        createdTime: map['createdTime'] != null
            ? map['createdTime'].toDate()
            : DateTime.now(),
        reference: map['reference'],
        search: List<String>.from(
          (map['search']),
        ),
        seen: List<String>.from(
          (map['seen']),
        ),
        topic: map['topic'] ?? {}
        // topic: map['topic'] ?? "",
        );
  }
}
