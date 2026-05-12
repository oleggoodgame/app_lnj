import 'package:app_lnj/shared/model/account_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileDatasources {
  Future<AccountModel?> getCurrentProfile(User user) async {
    final FirebaseFirestore _db = FirebaseFirestore.instance;
    final uid = user.uid;
    final document = await _db.collection("users").doc(uid).get();
    final data = document.data() ?? {};

    final email = data["email"] ?? "";
    final name = data["name"] ?? "";
    final surname = data["surname"] ?? "";
    final displayedName = data["displayedName"] ?? "";
    final address = data["address"] ?? "";

    return AccountModel(
      email: email,
      id: uid,
      name: name,
      surname: surname,
      displayedName: displayedName,
      address: address,
    );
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
