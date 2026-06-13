import 'package:app_lnj/shared/entities/account_role_enum.dart';

class Account {
  final String id;
  final String email;
  final String name;
  final String surname;
  final String displayedName;
  final String address;
  final AccountRoleEnum accountRole;
  Account({
    required this.id,
    required this.email,
    required this.name,
    required this.surname,
    required this.displayedName,
    required this.address,
    required this.accountRole,
  });

  Account copyWith({
    String? name,
    String? surname,
    String? displayedName,
    String? address,
    AccountRoleEnum? account_role_enum,
  }) {
    return Account(
      id: id,
      email: email,
      name: name ?? this.name,
      surname: surname ?? this.surname,
      displayedName: displayedName ?? this.displayedName,
      address: address ?? this.address,
      accountRole: account_role_enum ?? this.accountRole,
    );
  }

  bool get isAdmin {
    print(accountRole);
    return accountRole == AccountRoleEnum.admin;
  }
}
