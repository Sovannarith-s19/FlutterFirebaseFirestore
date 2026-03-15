import 'package:flutter/material.dart';
import 'package:flutter_firebase_firestore/service/firebase_service.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  final FirebaseService _service = FirebaseService();

  //Getter for the stream
  //Stream get productStream => _service.getProductsStream();

  //delete with feedback
  Future<void> deleteProduct(String id) async {
    try {
      await _service.deleteProduct(id);
      Get.snackbar(
        "Firebase",
        "Product Delete Successful",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // add Product
  Future<void> addProduct(
    String name,
    double price,
    String image,
    String description,
  ) async {
    try {
      Map<String, dynamic> data = {
        "name": name,
        "price": price,
        "image": image,
        "decription": description,
      };
      await _service.addProduct(data);
      Get.back();
      Get.snackbar(
        "Firebase",
        "Product added successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  //Read
  Stream get productStream => _service.getProductsStream();

  // --- UPDATE ---
  Future<void> updateProduct(
    String id,
    String name,
    double price,
    String image,
    String decription,
  ) async {
    try {
      Map<String, dynamic> data = {
        "name": name,
        "price": price,

        // "image": image,
        "decription": decription,
        "image": image,
      };

      await _service.updateProduct(id, data);
      Get.back();
      Get.snackbar("Updated", "Product successfull!");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
