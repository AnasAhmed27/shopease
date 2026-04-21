class ProductModel{
  String id;
  String name;
  String imageUrl;
  String description;
  String status;
  double rating;
  int price;
  int stock;
  int? qty;


  ProductModel({

    required this.id,
    required this.name,
    required this.imageUrl,
    required this.description,
    required this.status,
    required this.price,
    required this.rating,
    required this.stock,
    this.qty
  });


  factory ProductModel.fromJson(Map<String, dynamic> map){
    return ProductModel(
      id: map['id'], 
      name: map['name'], 
      imageUrl: map['imageUrl'], 
      description: map['description'], 
      status: map['status'], 
      price: map['price'],
      rating: map['rating'],
      stock: map['stock'],
        
    );
  }




  Map<String , dynamic> toJson(){

    return {
      'id' : id,
      'name' : name,
      'imageUrl' : imageUrl,
      'description':description,
      'status' : status,
      'price' : price,
      'rating' : rating,
      'stock': stock,
      'qty' : qty
    };

  }



  ProductModel copyWith({
    int? qty
  })=>ProductModel(
    id: id, 
    name: name, 
    imageUrl: imageUrl, 
    description: description, 
    status: status, 
    price: price, 
    rating: rating,
    stock: stock,
    qty: qty ?? this.qty
  );









}