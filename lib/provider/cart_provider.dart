// import 'package:flutter/material.dart';
// import 'package:shopease/models/product_model.dart';

// class CartNotifier extends ChangeNotifier{

//   List<ProductModel> _cartList =[];
//   List<ProductModel> get cartList => _cartList;





//   void addToCart(ProductModel product){
//     _cartList.add(product);
//     notifyListeners();
//   }


//   void removeFromCart(ProductModel product){
//     _cartList.remove(product);
//     notifyListeners();
//   }


//   incrementQty(){


//   }


//   decrementQty(){


//   }









// }

import 'package:flutter/material.dart';
import 'package:shopease/models/product_model.dart';

class CartNotifier extends ChangeNotifier {
  final List<ProductModel> _cartList = [];
  List<ProductModel> get cartList => _cartList;





  void addToCart(ProductModel product) {
    _cartList.add(product);
    notifyListeners();
  }

  void removeFromCart(ProductModel product) {
    _cartList.remove(product);
    notifyListeners();
  }

  void emptyCart() {
    _cartList.clear();
    notifyListeners();
  }

void incrementQty(ProductModel product) {
  int index = _cartList.indexOf(product);
  if (index != -1) {
    // Increment the quantity if the product is already in the cart list
    _cartList[index].qty = (_cartList[index].qty ?? 1) + 1;
  } else {
    // Set the quantity to 1 if the product is not in the cart list
    product.qty = 1;
  }
  notifyListeners();
}


  void decrementQty(ProductModel product) {
    int index = _cartList.indexOf(product);
    if (index != -1) {
      if ((_cartList[index].qty ?? 1) > 1) {
        _cartList[index].qty = (_cartList[index].qty ?? 1) - 1;
        notifyListeners();
      }
    }
  }



  void updateQty(ProductModel product, int qty){

    int index = _cartList.indexOf(product);

    _cartList[index].qty = qty;

    notifyListeners();
    

  }











  int subTotalPrice(){

    int totalPrice = 0;
    for (var element in _cartList) {
      totalPrice += element.price * element.qty!;
    }
    return totalPrice;

  }


  int shippingFee(){

    return 200;
  }



  
  int taxCharges(){

    return 100;
  }

  int TotalPrice(){

    return subTotalPrice() + shippingFee() + taxCharges();


  }




  






}
