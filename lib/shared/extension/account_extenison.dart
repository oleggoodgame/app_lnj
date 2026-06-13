import 'package:app_lnj/shared/entities/account_entities.dart';
import 'package:app_lnj/shared/model/account_model.dart';

extension AccountModelMapper on AccountModel {
  Account toEntity() {
    return Account(
      id: id,
      email: email,
      name: name,
      surname: surname,
      displayedName: displayedName,
      address: address,
      accountRole: accountRole,
    );
  }
}

extension AccountMapper on Account {
  AccountModel toModel() {
    return AccountModel(
      id: id,
      email: email,
      name: name,
      surname: surname,
      displayedName: displayedName,
      address: address,
      accountRole: accountRole,
    );
  }
}