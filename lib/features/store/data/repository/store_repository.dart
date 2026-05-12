import 'dart:io';
import 'package:app_lnj/features/store/data/datasources/firebase_datasorce.dart';
import 'package:app_lnj/features/store/domain/entity/store_entity.dart';
import 'package:app_lnj/features/store/domain/store_domain_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StoreRepository implements StoreDomainRepository {
  final FirebaseDatasorce datasorce;
  StoreRepository({required this.datasorce});

  @override
  Future<void> addStore(StoreEntity store) async {
    try {
      await datasorce.addStore(
        name: store.name,
        price: store.price,
        availabe: store.available,
        description: store.description,
        discount: store.discount,
        photoUrl: store.photoUrl,
      );
    } catch (e) {
      print(e);
      throw Exception("Не вдалось додати ");
    }
  }

  @override
  Future<List<StoreEntity>> loadStore() async {
    try {
      print("REPOSITORY");
      return await datasorce.loadStore();
    } catch (e) {
      print(e);
      throw Exception("Не вдалось завантажити ");
    }
  }

  @override
  Future<String> getUrlImage(File file) async {
    try {
      return await datasorce.getUrlImage(file);
    } catch (e) {
      throw Exception('Сталась помилка');
    }
  }

  @override
  Future<void> usePromocod(String promo) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      await datasorce.usePromocod(promo, user!.uid);
    } catch (e) {
      print(e);
      throw Exception('Такого промокоду нема');
    }
  }
}
