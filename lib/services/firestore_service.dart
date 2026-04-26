import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  // ➕ ADD ITEM
  Future<void> addItem(Map<String, dynamic> data) async {
    try {
      await db.collection("items").add({
        ...data,
        "createdAt": FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print("🔥 Firestore Error: $e");
      rethrow;
    }
  }

  // 📦 GET ITEMS
  Stream<QuerySnapshot> getItems() {
    return db
        .collection("items")
        .orderBy("createdAt", descending: true)
        .snapshots();
  }

  // ❌ DELETE ITEM (NEW)
  Future<void> deleteItem(String docId) async {
    try {
      await db.collection("items").doc(docId).delete();
    } catch (e) {
      print("🔥 Delete Error: $e");
      rethrow;
    }
  }

  Future<void> createOrder(Map<String, dynamic> data) async {
    try {
      await db.collection("orders").add({
        ...data,
        "createdAt": FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print("🔥 Order Error: $e");
      rethrow;
    }
  }
}
