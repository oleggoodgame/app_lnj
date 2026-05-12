import 'dart:io';

import 'package:app_lnj/features/store/domain/entity/store_entity.dart';

abstract class StoreDomainRepository {
  Future<List<StoreEntity>> loadStore();
  Future<void> addStore(StoreEntity store); 
  Future<String> getUrlImage(File file);
  Future<void> usePromocod(String promo);
}