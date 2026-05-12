import 'package:app_lnj/shared/entities/account_entities.dart';
import 'package:app_lnj/shared/model/account_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRemoteDataSource {
  Future<Account> login(String email, String password) async {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    if (credential.user == null) {
      throw FirebaseAuthException(
        code: 'unknown',
        message: 'Bad email or password',
      );
    }
    final FirebaseFirestore _db = FirebaseFirestore.instance;
    final uid = credential.user!.uid;
    final document = await _db.collection("users").doc(uid).get();
    final data = document.data() ?? {};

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

  Future<AccountModel> signup(
    String email,
    String password,
    String name,
    String surname,
  ) async {
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);

    if (credential.user == null) {
      throw FirebaseAuthException(
        code: 'unknown',
        message: 'This email registred',
      );
    }
    final FirebaseFirestore _db = FirebaseFirestore.instance;
    final uid = credential.user!.uid;
    await _db.collection("users").doc(uid).set({
      "id": uid,
      "email": email,
      "name": name,
      "surname": surname,
      "addres": "",
      "displayedName": "",
    });

    return AccountModel(
      email: email,
      id: uid,
      name: name,
      surname: surname,
      displayedName: "",
      address: "",
    );
  }

  Future<AccountModel> getCurrentUser(User user) async {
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

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
  }

  Future<void> deleteAccount(User user) async {
    final FirebaseFirestore _db = FirebaseFirestore.instance;
    final uid = user.uid;
    await FirebaseAuth.instance.signOut();
    _db.collection("users").doc(uid).delete();
    await FirebaseAuth.instance.currentUser!.delete();
  }
}
