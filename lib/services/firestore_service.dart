import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/service_item.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _userServicesRef {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw Exception('User not authenticated');
    return _db.collection('users').doc(uid).collection('services');
  }

  // CREATE
  Future<void> addService(String title, String description, String iconKey) async {
    await _userServicesRef.add({
      'title': title.trim(),
      'description': description.trim(),
      'iconKey': iconKey,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // READ (Real-time Stream)
  Stream<List<ServiceItem>> streamServices() {
    return _userServicesRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => ServiceItem.fromFirestore(doc)).toList());
  }

  // UPDATE
  Future<void> updateService(
      String id, String title, String description, String iconKey) async {
    await _userServicesRef.doc(id).update({
      'title': title.trim(),
      'description': description.trim(),
      'iconKey': iconKey,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // DELETE
  Future<void> deleteService(String id) async {
    await _userServicesRef.doc(id).delete();
  }
}