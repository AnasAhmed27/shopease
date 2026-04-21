class AddressModel {
  String id;
  String label;
  String name;
  String phone;
  String address;
  bool isDefault;

  AddressModel({
    required this.id,
    required this.label,
    required this.name,
    required this.phone,
    required this.address,
    required this.isDefault,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'],
      label: json['label'],
      name: json['name'],
      phone: json['phone'],
      address: json['address'],
      isDefault: json['isDefault'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'name': name,
      'phone': phone,
      'address': address,
      'isDefault': isDefault,
    };
  }
}
