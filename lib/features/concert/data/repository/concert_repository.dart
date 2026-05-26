import 'dart:io';

import 'package:app_lnj/features/concert/data/datasources/concert_datasources.dart';
import 'package:app_lnj/features/concert/domain/domain_repository_concert.dart';
import 'package:app_lnj/features/concert/domain/entity/concert_entity.dart';

class ConcertRepository implements DomainRepositoryConcert {
  final ConcertDatasources concertDatasources;
  const ConcertRepository(this.concertDatasources);
  @override
  Future<void> addConcert(
    String title,
    String data,
    String url,
    String photoUrl,
  ) async {
    await concertDatasources.addConcert(title, data, url, photoUrl);
  }

  @override
  Future<void> deleteConcert(ConcertEntity concert) async {
    concertDatasources.deleteConcert(concert);
  }

  @override
  Future<String> getUrlImage(File file) async {
    return await concertDatasources.getUrlImage(file);
  }

  @override
  Future<List<ConcertEntity>> getConcerts() async {
    print('Викликаємо репозиторій');
    return await concertDatasources.getConcerts();
  }

  @override
  Future<void> editConcert(
    String id,
    String? title,
    String? url,
    String? data,
  ) async {
    print('Викликаємо репозиторій');
    return await concertDatasources.editConcert(id, title, url, data);
  }
  
  @override
  Future<ConcertEntity> findConcert(String id) async {
    try {
      return await concertDatasources.findConcert(id);
    } catch (e) {
      print('Викликаємо репозиторій');
      throw Exception('Нема такого концерту');
    }
  }// Треба UseCase до цього
}
