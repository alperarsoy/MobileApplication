class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final String image;
  final String dimensions;
  final String colors;

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    required this.dimensions,
    required this.colors,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      title: json['title'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      image: (json['images'] as List<dynamic>?)?.first as String? ?? json['image'] as String,
      dimensions: json['dimensions'] is Map
          ? '${json['dimensions']['width']} x ${json['dimensions']['height']} x ${json['dimensions']['depth']} cm'
          : (json['dimensions'] as String? ?? ''),
      colors: json['colors'] as String? ?? (json['tags'] as List<dynamic>?)?.join(', ') ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'image': image,
      'dimensions': dimensions,
      'colors': colors,
    };
  }
}
