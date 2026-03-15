import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final CollectionReference _db = FirebaseFirestore.instance.collection(
    'products',
  );

  //Stream for real-time updates
  Stream<QuerySnapshot> getProductsStream() {
    return _db.snapshots();
  }

  //add product
  Future<void> addProduct(Map<String, dynamic> data) async {
    await _db.add(data);
  }

  //update Product
  Future<void> updateProduct(String id, Map<String, dynamic> data) async {
    await _db.doc(id).update(data);
  }

  //delete Product
  Future<void> deleteProduct(String id) async {
    await _db.doc(id).delete();
  }
}
