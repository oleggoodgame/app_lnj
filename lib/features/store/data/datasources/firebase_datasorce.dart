// class StoreEntity {
//   final String name;
//   final int price;
//   final bool available;
//   final int? discount;
//   final String description;
//   StoreEntity({
//     required this.name,
//     required this.price,
//     required this.available,
//     this.discount,
//     required this.description,
//   });
//   // в майбутньому побавитись з артикулом, категоріями, тегом
// }

import 'dart:io';

import 'package:app_lnj/features/store/data/model/store_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseDatasorce {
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
      description: description,
      photoUrl: photoUrl,
    );
    ref.set(storeModel.toMap());
  }

  Future<List<StoreModel>> loadStore() async {
    final collection = FirebaseFirestore.instance.collection('store');
    final data = await collection.get();
    final List<StoreModel> nodels = data.docs.map((da) {
      final mapa = da.data();
      print(mapa);
      return StoreModel.fromMap(mapa);
    }).toList();
    print("DATASOURCE");
    print(nodels.toList());
    print(nodels.length);
    return nodels;
  }

  Future<String> getUrlImage(File file) async {
    final ref = FirebaseStorage.instance
        .ref()
        .child('store')
        .child('${file.hashCode}.jpg');
    await ref.putFile(file);
    final url = ref.getDownloadURL();
    return url;
  }

  Future<void> usePromocod(String promo, String id) async {
    final promocod = await FirebaseFirestore.instance
        .collection('promo')
        .doc(promo)
        .get();
    if (promocod.exists) // тут нема isExisted? Як перевірити
    {
      final data = promocod.data();
      if (data!.isNotEmpty) {
        final prom = data['discount'];
        FirebaseFirestore.instance.collection('users').doc(id).set({
          "active_promo": prom,
        });
      }
      
      throw Exception();
    } else {}
  }
}
