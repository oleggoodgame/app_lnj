import 'package:app_lnj/features/shoho/data/datasource/shosho_datasource.dart';
import 'package:app_lnj/features/shoho/domain/urepository/shosho_domain_urepository.dart';

class ShoshoRepository extends ShoshoDomainUrepository {
  final ShoshoFirebaseDatasource datasource;
  ShoshoRepository(this.datasource);
  @override
  Future<void> attachPhoto() async {
    try {
      await datasource.attachPhoto();
    } catch (e) {
      throw Exception("Не змоглась виконатись надсилання");
    }
  }

  @override
  Future<void> sendMessageIdea({
    required String message,
    required String uid,
    required String email,
    String? phone,
    required String name,
    required String surname,
  }) async {
    try {
      await datasource.sendMessageIdea(message, uid, email, name, surname);
    } catch (e) {
      throw Exception("Не змоглась виконатись надсилання");
    }
  }

  @override
  Future<void> sendMessageWhoAreYou({
    required String message,
    required String uid,
    required String email,
    String? phone,
    required String name,
    required String surname,
  }) async {
    try {
      await datasource.sendMessageWhoAreYou(
        message,
        uid,
        email,
        phone,
        name,
        surname,
      );
    } catch (e) {
      throw Exception("Не змоглась виконатись надсилання");
    }
  }

  @override
  Future<void> sendMessageWomanOvulation({
    required String message,
    required String uid,
    required String email,
    String? phone,
    required String name,
    required String surname,
  }) async {
    try {
      await datasource.sendMessageWomanOvulation(
        message,
        uid,
        email,
        name,
        surname,
      );
    } catch (e) {
      throw Exception("Не змоглась виконатись надсилання");
    }
  }
}
