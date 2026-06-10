import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductViewModel extends ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  
  List<Product> _products = [];
  List<Product> get products => _products;

  // 1. Fungsi READ
  Future<void> fetchProducts() async {
    try {
      QuerySnapshot snapshot = await _db.collection('products').get();
      _products = snapshot.docs.map((doc) {
        return Product.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
      notifyListeners(); 
    } catch (e) {
      print("Error mengambil data: $e");
    }
  }

  // 2. Fungsi CREATE
  Future<void> addProduct(Product product) async {
    try {
      await _db.collection('products').add(product.toMap());
      await fetchProducts(); 
    } catch (e) {
      print("Error menambah data: $e");
    }
  }

  // 3. Fungsi UPDATE: Mengubah data di Firestore
  Future<void> updateProduct(String id, Product updatedProduct) async {
    try {
      // Mencari dokumen berdasarkan ID, lalu menimpanya dengan data baru
      await _db.collection('products').doc(id).update(updatedProduct.toMap());
      await fetchProducts(); // Refresh layar
    } catch (e) {
      print("Error mengubah data: $e");
    }
  }

  // 4. Fungsi DELETE: Menghapus data dari Firestore
  Future<void> deleteProduct(String id) async {
    try {
      // Mencari dokumen berdasarkan ID, lalu menghapusnya
      await _db.collection('products').doc(id).delete();
      await fetchProducts(); // Refresh layar
    } catch (e) {
      print("Error menghapus data: $e");
    }
  }
}