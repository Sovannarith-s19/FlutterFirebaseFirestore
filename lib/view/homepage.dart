import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_firestore/controller/product_controller.dart';
import 'package:flutter_firebase_firestore/view/add_product.dart';
import 'package:flutter_firebase_firestore/view/update_product.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';

class Homepage extends StatefulWidget {
  Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String searchQuery = "";
  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.put(ProductController());

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.blueGrey[50],
            prefixIcon: Icon(Icons.search, size: 30),
            hintText: "Search",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              //borderSide: BorderSide(width: 15, color: Colors.red),
            ),
          ),
          onChanged: (val) {
            setState(() {
              searchQuery = val.trim().toUpperCase();
            });
          },
        ),
        backgroundColor: Colors.green,

        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.menu, size: 30, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.shopping_cart, size: 30, color: Colors.white),
          ),
        ],
      ),
      //Stream builder is use for realTime UI (data change->UI change without refresh)
      body: StreamBuilder(
        //snapshots() : data in database change->data in app change suddently
        stream: (searchQuery.isEmpty)
            ? FirebaseFirestore.instance.collection('products').snapshots()
            : FirebaseFirestore.instance
                  .collection('products')
                  .where('name', isGreaterThanOrEqualTo: searchQuery)
                  .where('name', isLessThanOrEqualTo: searchQuery + '\uf8ff')
                  .snapshots(),

        builder: (context, snapshot) {
          if (snapshot.hasError) {
            print("Firestore Error: ${snapshot.error}");
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          if (ConnectionState.waiting == snapshot.connectionState) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData) {
            return Center(
              child: Text("No data Avaiable", style: TextStyle(fontSize: 20)),
            );
          }
          //snapshot.data!.docs is the list of results from Firebase
          if (snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.search_off, size: 80, color: Colors.grey),
                  const SizedBox(height: 10),
                  Text(
                    "No products found for '$searchQuery'",
                    style: const TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return Card(
            //color: Colors.blue[100],
            child: ListView.builder(
              itemCount: snapshot.data!.docs.length,
              itemBuilder: (context, index) {
                final product = snapshot.data!.docs[index];
                final deleteById = product.id;
                return Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
                  child: Container(
                    width: double.infinity,
                    height: 100,

                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 1,
                          spreadRadius: 1,
                          color: Colors.grey,
                        ),
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      //border: BoxBorder.all(color: Colors.grey, width: 0.5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.blueGrey[100],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            width: 100,
                            height: 80,
                            child: Image.network(
                              "${product['image']}",
                              width: 100,
                              height: 80,
                              //fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 20),
                          Container(
                            width: 180,
                            // height: 80,
                            // color: Colors.red,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${product['name']},",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  "${product['price']}\$",
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red,
                                  ),
                                ),
                                Text(
                                  "${product['decription']}",
                                  style: TextStyle(color: Colors.grey[700]),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    Get.to(
                                      () => UpdateProduct(
                                        name: product['name'],
                                        price: product['price'].toString(),
                                        image: product['image'],
                                        desc: product['decription'],
                                        id: product.id,
                                      ),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.edit,
                                    size: 25,
                                    color: Colors.blue,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Get.defaultDialog(
                                      title: "Delete Product",
                                      middleText:
                                          "Are you sure you want to delete this product?",
                                      textConfirm: "Delete",
                                      textCancel: "Cancel",
                                      confirmTextColor: Colors.white,
                                      buttonColor: Colors.red,
                                      onConfirm: () {
                                        // Calling the function from your ProductController
                                        controller.deleteProduct(deleteById);
                                        Get.back(); // Close the dialog
                                      },
                                    );
                                  },
                                  child: Icon(
                                    Icons.delete,
                                    size: 25,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(AddProduct());
        },
        child: Icon(Icons.add, size: 30),
      ),
    );
  }
}
