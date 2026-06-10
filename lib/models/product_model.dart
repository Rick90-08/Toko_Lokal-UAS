class Product {
  String? id; // ID dari Firebase
  String name;
  int price;
  String description;
  String imageUrl;

  Product({
    this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
  });

  // Mengubah data dari Firebase menjadi objek Product (Read)
  factory Product.fromMap(Map<String, dynamic> data, String documentId) {
    return Product(
      id: documentId,
      name: data['name'] ?? '',
      price: data['price'] ?? 0,
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
    );
  }

  // Mengubah objek Product menjadi bentuk Map untuk disimpan ke Firebase (Create/Update)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'description': description,
      'imageUrl': imageUrl,
    };
  }
}