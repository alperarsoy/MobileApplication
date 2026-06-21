import 'product.dart';

class Cart {
  static final Cart _instance = Cart._internal();
  factory Cart() => _instance;
  Cart._internal();

  final List<Product> _items = [];

  List<Product> get items => List.unmodifiable(_items);
  int get itemCount => _items.length;
  double get total => _items.fold(0.0, (sum, item) => sum + item.price);

  void add(Product product) => _items.add(product);
  void remove(Product product) => _items.remove(product);
  void clear() => _items.clear();
  bool contains(Product product) => _items.any((item) => item.id == product.id);
}
