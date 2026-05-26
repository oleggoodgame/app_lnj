import 'package:app_lnj/features/favorite/data/model/favorite_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class FirebaseDatasource {
  Future<List<FavoriteModel>> getFavorites();
  Future<bool> updateFavorites(FavoriteModel favorite);
  Future<void> removeFavorite(FavoriteModel favorite);
}

class FirebaseDatasourceImplements implements FirebaseDatasource {
  User? get user => FirebaseAuth.instance.currentUser;

  @override
  Future<bool> updateFavorites(FavoriteModel favorite) async {
    print("WORK DATABASE");
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .get();

    final favorites = doc.data()?['favorite'] as List<dynamic>? ?? [];

    final exists = favorites.any((item) {
      final map = item as Map<String, dynamic>;

      return map['id'] == favorite.id;
    });

    if (exists) {
      await removeFavorite(favorite);
      return false;
    } else {
      await FirebaseFirestore.instance.collection("users").doc(user!.uid).set({
        'favorite': FieldValue.arrayUnion([favorite.toMap()]),
      }, SetOptions(merge: true));
      return true;
    }
  }

  @override
  Future<List<FavoriteModel>> getFavorites() async {
    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(user!.uid)
        .get();
    final coins = doc.data()?['favorite'] as List<dynamic>? ?? [];

    return coins.map((favorite) {
      return FavoriteModel.fromMap(favorite as Map<String, dynamic>);
    }).toList();
  }

  @override
  Future<void> removeFavorite(FavoriteModel favorite) async {
    await FirebaseFirestore.instance.collection("users").doc(user!.uid).set({
      'favorite': FieldValue.arrayRemove([favorite.toMap()]),
    }, SetOptions(merge: true));
  }
}
