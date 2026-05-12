abstract class ShoshoDomainUrepository {
  Future<void> sendMessageWhoAreYou({
    required String message,
    required String uid,
    required String email,
    String? phone,
    required String name,
    required String surname,
  });
  Future<void> sendMessageWomanOvulation({
    required String message,
    required String uid,
    required String email,
    String? phone,
    required String name,
    required String surname,
  });
  Future<void> sendMessageIdea({
    required String message,
    required String uid,
    required String email,
    String? phone,
    required String name,
    required String surname,
  });
  Future<void> attachPhoto();
}
// uid,
//         email,
//         phone,
//         name,
//         surname,