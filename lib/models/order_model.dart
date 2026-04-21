import 'package:shopease/models/address_model.dart';
import 'package:shopease/models/product_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Import Firestore

class OrderModel {
  String id;
  List<ProductModel> products;
  String paymentType;
  String status;
  int totalPrice;
  AddressModel? shippingAddress;
  String orderDate; // Formatted date string for display
  Timestamp orderDateTimestamp; // Exact timestamp for ordering
  String shippingDate; // Formatted shipping date string for display

  OrderModel({
    required this.id,
    required this.products,
    required this.paymentType,
    required this.status,
    required this.totalPrice,
    required this.shippingAddress,
    required this.orderDate,
    required this.orderDateTimestamp,
    required this.shippingDate,
  });

  factory OrderModel.fromJson(Map<String, dynamic> map) {
    List<dynamic> productMap = map['products'];

    return OrderModel(
      id: map['id'],
      products: productMap.map((product) => ProductModel.fromJson(product)).toList(),
      paymentType: map['paymentType'],
      status: map['status'],
      totalPrice: map['totalPrice'],
      shippingAddress: AddressModel.fromJson(map['shippingAddress']),
      orderDate: map['orderDate'],
      orderDateTimestamp: map['orderDateTimestamp'], // Deserialize timestamp
      shippingDate: map['shippingDate'],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "products": products.map((product) => product.toJson()).toList(),
        "paymentType": paymentType,
        "status": status,
        "totalPrice": totalPrice,
        "shippingAddress": shippingAddress?.toJson(),
        "orderDate": orderDate,
        "orderDateTimestamp": orderDateTimestamp, // Serialize timestamp
        "shippingDate": shippingDate,
      };
}
