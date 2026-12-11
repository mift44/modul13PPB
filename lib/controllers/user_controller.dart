import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference _users =
      FirebaseFirestore.instance.collection('users');

  Stream<QuerySnapshot> streamUsers() {
    return _users.orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> createUsers(String name, String description) {
    return _users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}