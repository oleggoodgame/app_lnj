import 'dart:io';

import 'package:app_lnj/features/concert/domain/entity/concert_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class ConcertDatasources {
  Future<void> addConcert(
    String title,
    String data,
    String url,
    String photoUrl,
  ) async {
    final doc = FirebaseFirestore.instance.collection('concert').doc();
    final concert = ConcertEntity(
      id: doc.id,
      data: data,
      url: url,
      title: title,
      photoUrl: photoUrl,
    );
    print(concert.toMap());
    await doc.set(concert.toMap());
  }

  Future<List<ConcertEntity>> getConcerts() async {
    final database = FirebaseFirestore.instance.collection('concert');
    final docs = await database.get();
    print("База даних грузимо");

    final concerts = docs.docs.map((getet) {
      final data = getet.data();
      return ConcertEntity.fromMap(data);
    }).toList();
    print("Конвертуємо");
    print(concerts);
    return concerts;
  }

  Future<void> deleteConcert(ConcertEntity concert) async {
    final collection = FirebaseFirestore.instance.collection('concert');
    await collection.doc(concert.id).delete();
  }

  Future<String> getUrlImage(File file) async {
    print('Получаємо фотку юрл');
    final ref = FirebaseStorage.instance
        .ref()
        .child('concert_')
        .child('${file.hashCode}.jpg');
    await ref.putFile(file);
    final url = await ref.getDownloadURL();
    print(url);
    return url;
  }

  Future<void> editConcert(
    String id,
    String? title,
    String? url,
    String? data,
  ) async {
    final Map<String, dynamic> updatedData = {};

    if (title != null) {
      updatedData['title'] = title;
    }

    if (url != null) {
      updatedData['url'] = url;
    }

    if (data != null) {
      updatedData['data'] = data;
    }

    await FirebaseFirestore.instance
        .collection('concert')
        .doc(id)
        .update(updatedData);
  }

  // Future<void> likeConcert(String id) async {
  //   final database = FirebaseFirestore.instance.collection('likes');
  // }

  Future<ConcertEntity> findConcert(String id) async {
    final doc = await FirebaseFirestore.instance.collection('concert').doc(id).get();
    final map = doc.data()!;
    return ConcertEntity.fromMap(map);
  }
}
