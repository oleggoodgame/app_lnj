import 'dart:io';
import 'package:app_lnj/features/store/domain/entity/store_entity.dart';

abstract class StoreDomainRepository {
  Future<List<StoreEntity>> loadStore();
  Future<void> addStore({
    required String name,
    required int price,
    required bool available,
    int? discount,
    required String description,
    required String photoUrl,
  });
  Future<String> getUrlImage(File file);
  Future<void> usePromocod(String promo);
  Future<StoreEntity> findStore(String id);
  Future<void> removeStore(StoreEntity store);
}
