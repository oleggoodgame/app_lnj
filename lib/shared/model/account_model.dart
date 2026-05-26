import 'package:app_lnj/shared/entities/account_entities.dart';
import 'package:app_lnj/shared/entities/account_role_enum.dart';


class AccountModel extends Account {
  AccountModel({
    required super.accountRole,
    required super.id,
    required super.email,
    required super.name,
    required super.surname,
    required super.displayedName,
    required super.address,
  });
  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      surname: json['surname'] as String,
      displayedName:
          json['displayed_name']
              as String,
      address: json['address'] as String,
      accountRole: json['accountRole'] as AccountRoleEnum
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'surname': surname,
      'displayed_name': displayedName,
      'address': address,
      'accountRole': accountRole,
    };
  }
}
