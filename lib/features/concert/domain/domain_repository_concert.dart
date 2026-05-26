import 'dart:io';

import 'package:app_lnj/features/concert/domain/entity/concert_entity.dart';

abstract class DomainRepositoryConcert {
  Future<void> addConcert(
    String title,
    String data,
    String url,
    String photoUrl,
  );
  Future<List<ConcertEntity>> getConcerts();
  Future<void> deleteConcert(ConcertEntity concert);
  Future<String> getUrlImage(File file);
  Future<void> editConcert(String id, String? title, String? url, String? data);
  Future<ConcertEntity> findConcert(String id);
}
