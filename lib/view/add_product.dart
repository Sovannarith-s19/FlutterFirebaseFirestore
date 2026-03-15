import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_firestore/controller/product_controller.dart';
import 'package:get/get_instance/get_instance.dart';
//import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';

class AddProduct extends StatelessWidget {
  AddProduct({super.key});
  final ProductController controller = Get.find();
  TextEditingController name = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController image = TextEditingController();
  TextEditingController description = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Screen"), backgroundColor: Colors.green),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: name,
              decoration: InputDecoration(
                hintText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: price,
              decoration: InputDecoration(
                hintText: "price",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: image,
              decoration: InputDecoration(
                hintText: "image",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: description,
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
              fixedSize: Size(180, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            onPressed: () {
              if (name.text.trim().isNotEmpty &&
                  price.text.trim().isNotEmpty &&
                  image.text.trim().isNotEmpty &&
                  description.text.trim().isNotEmpty) {
                controller.addProduct(
                  name.text,
                  double.tryParse(price.text) ?? 0.0,
                  image.text,
                  description.text,
                );
                // await FirebaseFirestore.instance.collection("products").add({
                //   "name": name.text,
                //   "price": price.text,
                //   "image": image.text,
                //   "decription": description.text,
              } //);

              //   Get.snackbar(
              //     "Firebase",
              //     "Add data successfully",
              //     backgroundColor: Colors.blueGrey[100],
              //     colorText: Colors.black,
              //     duration: Duration(seconds: 3),
              //   );
              //   //clear form:
              //   name.clear();
              //   price.clear();
              //   image.clear();
              //   description.clear();
              //   return;
              // }
              // //if add failed
              // Get.snackbar(
              //   "Firebase",
              //   "Something went wrong",
              //   backgroundColor: Colors.blueGrey[100],
              //   colorText: Colors.black,
              //   duration: Duration(seconds: 3),
              // );
            },
            child: Text(
              "Add",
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
