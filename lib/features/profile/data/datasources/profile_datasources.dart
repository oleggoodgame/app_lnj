import 'package:app_lnj/shared/entities/account_role_enum.dart';
import 'package:app_lnj/shared/model/account_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileDatasources {
  Future<AccountModel?> getCurrentProfile() async {
    final FirebaseFirestore _db = FirebaseFirestore.instance;
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final document = await _db.collection("users").doc(uid).get();
    final data = document.data() ?? {};

    final email = data["email"] ?? "";
    final name = data["name"] ?? "";
    final surname = data["surname"] ?? "";
    final displayedName = data["displayedName"] ?? "";
    final address = data["address"] ?? "";
    final accountRoleString = data["accountRole"] ?? "AccountRoleEnum.user";
    final accountRole = accountRoleString == "AccountRoleEnum.user"
        ? AccountRoleEnum.user
        : AccountRoleEnum.admin;
    return AccountModel(
      accountRole: accountRole,
      email: email,
      id: uid,
      name: name,
      surname: surname,
      displayedName: displayedName,
      address: address,
    );
  }

  Future<void> setAdmin(String email) async {
    final FirebaseFirestore _db = FirebaseFirestore.instance;
    final document = await _db.collection("users").get();
    // String id = '';
    document.docChanges.forEach((element) {
      final mapData = element.doc.data();
      if (mapData!['accountRole'] == email) {
        _db.collection('users').doc(mapData['id']).set({
          "accountRole": AccountRoleEnum.admin.toString(),
        });
      }
    });
  }

  Future<void> setUser(String email) async {
    final FirebaseFirestore _db = FirebaseFirestore.instance;
    final document = await _db.collection("users").get();
    // String id = '';
    document.docChanges.forEach((element) {
      final mapData = element.doc.data();
      if (mapData!['accountRole'] == email) {
        _db.collection('users').doc(mapData['id']).set({
          "accountRole": AccountRoleEnum.user.toString(),
        });
      }
    });
  }

  Future<void> updateProfile(User user, AccountModel account) async {
    final FirebaseFirestore _db = FirebaseFirestore.instance;
    final uid = user.uid;

    await _db.collection("users").doc(uid).set({
      "email": account.email,
      "name": account.name,
      "surname": account.surname,
      "displayedName": account.displayedName,
      "address": account.address,
    }, SetOptions(merge: true));
  }
}
