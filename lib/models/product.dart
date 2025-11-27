class Product {
  int? id;
  String name;
  double price;
  int stock;
  int? categoryId;
  String? barcode;
  String? description;
  String? imageUrl;

  Product({
    this.id,
    required this.name,
    required this.price,
    required this.stock,
    this.categoryId,
    this.barcode,
    this.description,
    this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'stock': stock,
      'categoryId': categoryId,
      'barcode': barcode,
      'description': description,
      'imageUrl': imageUrl,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      stock: map['stock'],
      categoryId: map['categoryId'],
      barcode: map['barcode'],
      description: map['description'],
      imageUrl: map['imageUrl'],
    );
  }

  Product copyWith({
    int? id,
    String? name,
    double? price,
    int? stock,
    int? categoryId,
    String? barcode,
    String? description,
    String? imageUrl,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      categoryId: categoryId ?? this.categoryId,
      barcode: barcode ?? this.barcode,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
