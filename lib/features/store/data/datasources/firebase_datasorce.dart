import 'dart:io';

import 'package:app_lnj/features/store/data/model/store_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

abstract class IFirebaseDatasource {
  Future<void> addStore({
    required String name,
    required int price,
    required bool availabe,
    int? discount,
    required String description,
    required String photoUrl,
  });

  Future<List<StoreModel>> loadStore();

  Future<String> getUrlImage(File file);

  Future<void> usePromocod(String promo, String id);

  Future<StoreModel> findStore(String id);

  Future<void> removeStore(StoreModel store);
}

class FirebaseDatasorce implements IFirebaseDatasource {
  @override
  Future<void> addStore({
    required String name,
    required int price,
    required bool availabe,
    int? discount,
    required String description,
    required String photoUrl,
  }) async {
    final ref = FirebaseFirestore.instance.collection('store').doc();

    final storeModel = StoreModel(
      id: ref.id,
      name: name,
      price: price,
      available: availabe,
      discount: discount,
      description: description,
      photoUrl: photoUrl,
    );

    await ref.set(storeModel.toMap());
  }

  @override
  Future<List<StoreModel>> loadStore() async {
    final collection = FirebaseFirestore.instance.collection('store');

    final data = await collection.get();

    final List<StoreModel> models = data.docs.map((da) {
      final map = da.data();

      return StoreModel.fromMap(map);
    }).toList();

    return models;
  }

  @override
  Future<String> getUrlImage(File file) async {
    final ref = FirebaseStorage.instance
        .ref()
        .child('store')
        .child('${file.hashCode}.jpg');

    await ref.putFile(file);

    final url = await ref.getDownloadURL();

    return url;
  }

  @override
  Future<void> usePromocod(String promo, String id) async {
    final promocod = await FirebaseFirestore.instance
        .collection('promo')
        .doc(promo)
        .get();

    if (promocod.exists) {
      final data = promocod.data();

      if (data != null) {
        final prom = data['discount'];

        await FirebaseFirestore.instance.collection('users').doc(id).set({
          "active_promo": prom,
        }, SetOptions(merge: true));
      }
    } else {
      throw Exception("Промокод не знайдений");
    }
  }

  @override
  Future<StoreModel> findStore(String id) async {
    final doc = await FirebaseFirestore.instance
        .collection('store')
        .doc(id)
        .get();

    if (!doc.exists) {
      throw Exception("Store not found");
    }

    final map = doc.data()!;

    return StoreModel.fromMap(map);
  }

  @override
  Future<void> removeStore(StoreModel store) async {
    final collection = FirebaseFirestore.instance.collection('store');
    await collection.doc(store.id).delete();
  }
}
