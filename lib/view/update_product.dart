import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_firestore/controller/product_controller.dart';
import 'package:flutter_firebase_firestore/view/homepage.dart';
import 'package:get/get.dart';

class UpdateProduct extends StatelessWidget {
  ProductController controller = ProductController();
  late TextEditingController nameController = TextEditingController();
  late TextEditingController priceController = TextEditingController();
  late TextEditingController imageController = TextEditingController();
  late TextEditingController descriptionController = TextEditingController();
  late String id;
  UpdateProduct({
    super.key,
    required name,
    required price,
    required image,
    required desc,
    required String id,
  }) {
    this.id = id;
    //convert data got from homepage to put in TextEditingController
    nameController = TextEditingController(text: name);
    priceController = TextEditingController(text: price);
    imageController = TextEditingController(text: image);
    descriptionController = TextEditingController(text: desc);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Product")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: priceController,
              decoration: InputDecoration(
                hintText: "price",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: imageController,
              decoration: InputDecoration(
                hintText: "image",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                hintText: "description",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              fixedSize: Size(250, 60),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            onPressed: () {
              controller.updateProduct(
                id,
                nameController.text,
                double.parse(priceController.text),
                imageController.text,
                descriptionController.text,
              );

              nameController.clear();
              priceController.clear();
              imageController.clear();
              descriptionController.clear();

              // Get.snackbar(
              //   "Firebase",
              //   "Update sucessfully",
              //   backgroundColor: Colors.blueGrey,
              //   colorText: Colors.white,
              //   duration: Duration(seconds: 3),
              //   icon: Icon(Icons.check, color: Colors.blue),
              // );
              // Get.off(Homepage());
            },
            child: Text(
              "Save to Update",
              style: TextStyle(
                fontSize: 25,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
