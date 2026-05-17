import 'package:cloud_firestore/cloud_firestore.dart';

import 'auth_services.dart';

class CrudServices {
  CrudServices._();

  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static CollectionReference<Map<String, dynamic>> get _contacts {
    final user = AuthServices.currentUser;
    if (user == null) {
      throw StateError('User must be signed in to manage contacts.');
    }

    return _firestore.collection('users').doc(user.uid).collection('contacts');
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> contactsStream() {
    return _contacts.orderBy('name').snapshots();
  }

  static Future<void> addContact({
    required String name,
    required String phone,
    required String email,
    required String address,
  }) {
    return _contacts.add({
      'name': name.trim(),
      'phone': phone.trim(),
      'email': email.trim(),
      'address': address.trim(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> updateContact({
    required String id,
    required String name,
    required String phone,
    required String email,
    required String address,
  }) {
    return _contacts.doc(id).update({
      'name': name.trim(),
      'phone': phone.trim(),
      'email': email.trim(),
      'address': address.trim(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> deleteContact(String id) {
    return _contacts.doc(id).delete();
  }
}
