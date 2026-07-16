import 'package:cloud_firestore/cloud_firestore.dart';

class AdminModel {
  final String name;
  final String password;
  final String role;
  final String id;
  final String email;
  final DocumentReference? reference;
  final DateTime createdTime;
  final bool delete;
  final List<String> search;
  final int status;

  AdminModel({
    required this.name,
    required this.password,
    this.reference,
    required this.email,
    required this.id,
    required this.role,
    required this.createdTime,
    required this.status,
    required this.delete,
    required this.search,
  });

  AdminModel copyWith({
    String? name,
    String? password,
    String? id,
    String? role,
    String? email,
    bool? delete,
    DocumentReference? reference,
    List<String>? search,
    DateTime? createdTime,
    int? status,
  }) {
    return AdminModel(
      name: name ?? this.name,
      password: password ?? this.password,
      id: id ?? this.id,
      email: email ?? this.email,
      role: role ?? this.role,
      delete: delete ?? this.delete,
      search: search ?? this.search,
      reference: reference ?? this.reference,
      createdTime: createdTime ?? this.createdTime,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'password': password,
      'reference': reference,
      'createdTime': createdTime,
      'email': email,
      'search': search,
      'delete': delete,
      'id': id,
      'role': role,
      'status': status,
    };
  }

  factory AdminModel.fromMap(dynamic map) {
    Map<String, dynamic> mapData = {
      "name": "",
      "password": "",
      "delete": false,
      "email": "",
      "id": "",
      "role": "",
      "search": [""],
      "createdDate": DateTime.now(),
      "reference": "",
      "status": 0,
    };

    for (var a in mapData.keys) {
      if (!map.keys.contains(a)) {
        map["reference"].update({a: mapData[a]});
      }
    }
    return AdminModel(
      name: map['name'] ?? '',
      password: map['password'] ?? '',
      email: map['email'] ?? '',
      delete: map['delete'] ?? false,
      id: map['id'] ?? '',
      role: map['role'] ?? '',
      reference: map['reference'],
      createdTime: map['createdTime'] != null
          ? map['createdTime'].toDate()
          : DateTime.now(),
      search: List<String>.from(
        (map['search']),
      ),
      status: map['status'] ?? 0,
    );
  }
}
