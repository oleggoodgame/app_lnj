import 'package:cloud_firestore/cloud_firestore.dart';

class ShoshoFirebaseDatasource {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  Future<void> sendMessageWhoAreYou(
    String message,
    String uid,
    String email,
    String? phone,
    String name,
    String surname,
  ) async {
    await _firebaseFirestore.collection('message_whoareyou').doc(uid).set({
      'message': message,
      'email': email,
      'name': name,
      'surname': surname,
    });
  }

  Future<void> sendMessageWomanOvulation(
    String message,
    String uid,
    String email,
    String name,
    String surname,
  ) async {
    await _firebaseFirestore.collection('message_woman').doc(uid).set({
      'message': message,
      'email': email,
      'name': name,
      'surname': surname,
    });
  }

  Future<void> sendMessageIdea(
    String message,
    String uid,
    String email,
    String name,
    String surname,
  ) async {
    await _firebaseFirestore.collection('message_idea').doc(uid).set({
      'message': message,
      'email': email,
      'name': name,
      'surname': surname,
    });
  }

  Future<void> attachPhoto() async {}
}
