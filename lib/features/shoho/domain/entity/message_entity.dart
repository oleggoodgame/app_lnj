class MessageEntity {
  final String id;
  final String uid;
  final String message;
  String? phone;
  final String name;
  final String surname;
  final String email;
  MessageEntity({
    required this.id,
    required this.uid,
    required this.email,
    required this.message,
    required this.name,
    required this.surname,
    this.phone,
  });
}
