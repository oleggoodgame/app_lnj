import 'dart:io';
import 'package:app_lnj/features/store/data/datasources/firebase_datasorce.dart';
import 'package:app_lnj/features/store/data/model/store_model.dart';
import 'package:app_lnj/features/store/domain/entity/store_entity.dart';
import 'package:app_lnj/features/store/domain/store_domain_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StoreRepository implements StoreDomainRepository {
  final FirebaseDatasorce datasorce;
  StoreRepository({required this.datasorce});

  @override
  Future<void> addStore({
    required String name,
    required int price,
    required bool available,
    int? discount,
    required String description,
    required String photoUrl,
  }) async {
    try {
      await datasorce.addStore(
        name: name,
        price: price,
        availabe: available,
        description: description,
        discount: discount,
        photoUrl: photoUrl,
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

  @override
  Future<StoreEntity> findStore(String id) async {
    try {
      return await datasorce.findStore(id);
    } catch (e) {
      print('Викликаємо репозиторій');
      throw Exception('Нема такого концерту');
    }
  }

  @override
  Future<void> removeStore(StoreEntity store) async {
    try {
      final StoreModel storeModel = StoreModel.fromEntity(store);
      return await datasorce.removeStore(storeModel);
    } catch (e) {
      print('Викликаємо репозиторій');
      throw Exception('Нема такого концерту');
    }
  }
}
