class Account {
  final String id;
  final String email;
  final String name;
  final String surname;
  final String displayedName;
  final String address;

  Account({
    required this.id,
    required this.email,
    required this.name,
    required this.surname,
    required this.displayedName,
    required this.address,
  });

Account copyWith({
  String? name,
  String? surname,
  String? displayedName,
  String? address,
}) {
  return Account(
    id: id,
    email: email,
    name: name ?? this.name,
    surname: surname ?? this.surname,
    displayedName: displayedName ?? this.displayedName,
    address: address ?? this.address,
  );
}}