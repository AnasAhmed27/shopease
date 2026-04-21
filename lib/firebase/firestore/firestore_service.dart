import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shopease/models/address_model.dart';
import 'package:shopease/models/category_model.dart';
import 'package:shopease/models/order_model.dart';
import 'package:shopease/models/product_model.dart';
import 'package:shopease/models/user_model.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:toastification/toastification.dart';

class FireStoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();



  /////////////////////////////////////////////// CATEGORIES & PRODUCTS///////////////////////////////////////    

  // -- GET CATEGORIES
  Stream<List<CategoryModel>> getCategories() {
    return _firestore
        .collection('categories')
        .orderBy('name', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return CategoryModel.fromJson({
          'id': doc['id'],
          'name': doc['name'],
          'imageUrl': doc['imageUrl'],
          'description': doc['description'],
          'icon': doc['icon']
        });
      }).toList();
    });
  }





  // -- GET PRODUCTS CATEOGRY VISE
  Stream<List<ProductModel>> getProductsCategory(String categoryId){
    return _firestore
    .collection("categories")
    .doc(categoryId)
    .collection("products")
    .snapshots()
    .map((snapshot){
      return snapshot.docs.map((doc){
        return ProductModel.fromJson(doc.data());
      }).toList();

    });
  }











  // -- GET PRODUCTS
  Stream<List<ProductModel>> getPopularProducts() {
    return _firestore
        .collectionGroup('products')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ProductModel.fromJson(doc.data());
      }).toList();
    });
  }




// -- SEARCH PRODUCTS NAME VISE
Stream<List<ProductModel>> searchProducts(String query) {
  if (query.isEmpty) {
    // If the query is empty, return an empty stream
    return Stream.value([]);
  }
  
  String upperCaseQuery = query.toUpperCase(); // Convert query to uppercase
  
  return _firestore
      .collectionGroup('products')
      .orderBy('name') // Order the results by 'name' field
      .startAt([upperCaseQuery]) // Start at the specified query (case-insensitive)
      .endAt(['$upperCaseQuery\uf8ff']) // End at the last possible value
      .snapshots()
      .map((snapshot) => snapshot.docs.map((doc) => ProductModel.fromJson(doc.data())).toList());
}

  // -- ADD TO FAVOURITE
  Future addToFavourites(String productId, BuildContext context) async {


    try {
      DocumentReference userDoc =
          _firestore.collection('users').doc(_auth.currentUser!.uid);
      // -- get the current list of document snapshot
      DocumentSnapshot userSnapshot = await userDoc.get();
      Map<String, dynamic> docMap =
          userSnapshot.data() as Map<String, dynamic>;

      List<dynamic> favourites = docMap['favourites'];

      if (!favourites.contains(productId)) {

        favourites.add(productId.toString());
        await userDoc.update({
          'favourites': favourites
        }).then((value) {
          displayMessage("Added to wishlist", context);
        });

      } else {
        
        favourites.remove(productId.toString());
        await userDoc.update({
          'favourites': favourites
        }).then((value) {
          displayMessage("Removed from wishlist", context);
        });
  
      }
    } catch (e) {
      print('Error updating isFav status: $e');
      // Handle any potential errors here
    }
  }

  // -- GET FAVOURITE PRODUCTS
  Stream<List<ProductModel>> getFavoriteProducts() {
    return _firestore
        .collection('users')
        .doc(_auth.currentUser!.uid)
        .snapshots()
        .asyncMap((snapshot) async {
      List<dynamic> favorites = snapshot.data()?['favourites'] ?? [];

      // Fetch products for favorite IDs
      List<ProductModel> favoriteProducts = [];
      for (String productId in favorites) {
        QuerySnapshot productSnapshot = await _firestore
            .collectionGroup('products')
            .where('id', isEqualTo: productId)
            .get();
        if (productSnapshot.docs.isNotEmpty) {
          favoriteProducts.add(ProductModel.fromJson(
              productSnapshot.docs.first.data() as Map<String, dynamic>));
        }
      }

      return favoriteProducts;
    });
  }












  ///////////////////////////////////////////  USER INFORMATION //////////////////////////////////////////////


  Stream<UserModel> getUserInfo(){

    return  _firestore
    .collection('users')
    .doc(_auth.currentUser!.uid)
    .snapshots()
    .map((snapshot){

      return UserModel.fromJson(snapshot.data() as Map<String, dynamic>);


    });
    
  }  


  Future updateUserInfo(String firstName, lastName, phone)async{
    

    _firestore
    .collection('users')
    .doc(_auth.currentUser!.uid)
    .update({

      'firstName' :firstName,
      'lastName' : lastName,
      'phone' : phone

    });


  }








  


  ///////////////////////////////////////////  DELIVERY ADDRESS  //////////////////////////////////////////////
  
Future<void> addDeliveryAddress(String label, name, phone, address) async {
  String addressId = DateTime.now().microsecondsSinceEpoch.toString();

  await _firestore
      .collection('users')
      .doc(_auth.currentUser!.uid)
      .collection('address')
      .doc(addressId)
      .set({
    'id': addressId,
    'label': label,
    'name': name,
    'phone': phone,
    'address': address,
    'isDefault': false, // Set isDefault initially to false
  });
}

Future<void> updateDeliveryAddress(
    String id, label, name, phone, address) async {
  await _firestore
      .collection('users')
      .doc(_auth.currentUser!.uid)
      .collection('address')
      .doc(id)
      .update({
    'label': label,
    'name': name,
    'phone': phone,
    'address': address,
  });
}

Future<void> deleteDeliveryAddress(String id) async {
  await _firestore
      .collection('users')
      .doc(_auth.currentUser!.uid)
      .collection('address')
      .doc(id)
      .delete();
}

Future<void> setDefaultAddress(String addressId) async {
  // Get the reference to the user's address collection
  CollectionReference addressesCollection = _firestore
      .collection('users')
      .doc(_auth.currentUser!.uid)
      .collection('address');

  // Start a batch operation
  WriteBatch batch = _firestore.batch();

  // Get all addresses of the user
  QuerySnapshot querySnapshot = await addressesCollection.get();

  // Unset isDefault for all addresses
  for (QueryDocumentSnapshot snapshot in querySnapshot.docs) {
    batch.update(snapshot.reference, {'isDefault': false});
  }

  // Set isDefault for the selected address
  batch.update(
    addressesCollection.doc(addressId),
    {'isDefault': true},
  );

  // Commit the batch operation
  await batch.commit();
}



  Stream<List<AddressModel>> getDeliveryAddressList(){
    return 
    _firestore
    .collection('users')
    .doc(_auth.currentUser!.uid)
    .collection('address')
    .snapshots()
    .map((snapshot){

      return snapshot.docs.map((doc){

        return AddressModel.fromJson(doc.data());


      }).toList();

    });
  }



Stream<List<AddressModel>> getDefaultAddress(){
  return _firestore
  .collection('users')
  .doc(_auth.currentUser!.uid)
  .collection('address')
  .where('isDefault', isEqualTo: true)
  .snapshots()
  .map((snapshot){

    return snapshot.docs.map((doc){
      return AddressModel.fromJson(doc.data());

    }).toList();

  });
}


  


  ///////////////////////////////////////////   ORDER  //////////////////////////////////////////////


  Future<void> placeOrder(OrderModel order) async {
    try {
      await _firestore
      .collection('users')
      .doc(_auth.currentUser!.uid)
      .collection('orders')
      .doc(order.id)
      .set(order.toJson());
    } catch (e) {
      print("Error placing order: $e");
      rethrow;
    }
  }


Stream<List<OrderModel>> getAllOngoingOrders() {
    return _firestore
        .collection('users')
        .doc(_auth.currentUser!.uid)
        .collection('orders')
        .where('status', whereIn: ['pending', 'processing', 'picking', 'dispatched'])
        .orderBy('orderDateTimestamp', descending: true)
        .snapshots()
        .map((snapshot){

          return snapshot.docs.map((doc){

            return OrderModel.fromJson(doc.data() as Map<String, dynamic>);

          }).toList();

        });
  }






    Stream<List<OrderModel>> getAllDeliveredOrders(){
    return _firestore
      .collection('users')
      .doc(_auth.currentUser!.uid)
      .collection('orders')
      .where('status', isEqualTo: 'delivered')
      .snapshots()
      .map((snapshot){
        return snapshot.docs.map((doc){
          return OrderModel.fromJson(doc.data() as Map<String,dynamic>);
        }).toList();
      });
  }



  
  
  // Stream<List<Map<String,dynamic>>> getAllOrders(){
  //   return _firestore
  //     .collection('users')
  //     .doc(_auth.currentUser!.uid)
  //     .collection('orders')
  //     .snapshots()
  //     .map((snapshot){
  //       return snapshot.docs.map((doc){
  //         return doc.data() as Map<String,dynamic>;
  //       }).toList();
  //     });
  // }



  
  




















}
