import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/category.dart' as models;
import '../database/database_helper.dart';

class ProductProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  List<Product> _products = [];
  List<models.Category> _categories = [];

  // Sample data for demo
  final List<models.Category> _sampleCategories = [
    models.Category(
      id: 1,
      name: 'Food & Beverages',
      description: 'Food items and drinks',
    ),
    models.Category(
      id: 2,
      name: 'Electronics',
      description: 'Electronic devices and accessories',
    ),
    models.Category(
      id: 3,
      name: 'Clothing',
      description: 'Clothing and fashion items',
    ),
  ];

  final List<Product> _sampleProducts = [
    Product(
      id: 1,
      name: 'Nasi Goreng',
      price: 15000,
      stock: 50,
      categoryId: 1,
      barcode: '1001',
      description: 'Fried rice with vegetables and egg',
      imageUrl:
          'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=400',
    ),
    Product(
      id: 2,
      name: 'Ayam Bakar',
      price: 25000,
      stock: 30,
      categoryId: 1,
      barcode: '1002',
      description: 'Grilled chicken with spices',
      imageUrl:
          'https://images.unsplash.com/photo-1598103442097-8b74394b95c6?w=400',
    ),
    Product(
      id: 3,
      name: 'Es Teh Manis',
      price: 5000,
      stock: 100,
      categoryId: 1,
      barcode: '1003',
      description: 'Sweet iced tea',
      imageUrl:
          'https://images.unsplash.com/photo-1544148103-0773bf10d330?w=400',
    ),
    Product(
      id: 4,
      name: 'Kopi Hitam',
      price: 8000,
      stock: 80,
      categoryId: 1,
      barcode: '1004',
      description: 'Black coffee',
      imageUrl:
          'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=400',
    ),
    Product(
      id: 5,
      name: 'USB Cable',
      price: 25000,
      stock: 20,
      categoryId: 2,
      barcode: '2001',
      description: 'Type-C USB cable for charging',
      imageUrl:
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
    ),
    Product(
      id: 6,
      name: 'Wireless Mouse',
      price: 75000,
      stock: 15,
      categoryId: 2,
      barcode: '2002',
      description: 'Bluetooth wireless mouse',
      imageUrl:
          'https://images.unsplash.com/photo-1527814050087-3793815479db?w=400',
    ),
    Product(
      id: 7,
      name: 'T-Shirt',
      price: 50000,
      stock: 25,
      categoryId: 3,
      barcode: '3001',
      description: 'Cotton t-shirt, various sizes',
      imageUrl:
          'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400',
    ),
    Product(
      id: 8,
      name: 'Jeans',
      price: 150000,
      stock: 10,
      categoryId: 3,
      barcode: '3002',
      description: 'Denim jeans pants',
      imageUrl:
          'https://images.unsplash.com/photo-1542272604-787c3835535d?w=400',
    ),
  ];

  List<Product> get products => _products;
  List<models.Category> get categories => _categories;

  Future<void> loadProducts() async {
    _products = await _dbHelper.getProducts();
    notifyListeners();
  }

  Future<void> loadCategories() async {
    _categories = await _dbHelper.getCategories();
    notifyListeners();
  }

  Future<void> loadData() async {
    // For demo purposes, use sample data instead of database
    _categories = _sampleCategories;
    _products = _sampleProducts;
    notifyListeners();

    // Uncomment below for actual database usage
    // await loadProducts();
    // await loadCategories();
  }

  Future<bool> addProduct(Product product) async {
    try {
      int id = await _dbHelper.insertProduct(product);
      product.id = id;
      _products.add(product);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateProduct(Product product) async {
    try {
      await _dbHelper.updateProduct(product);
      int index = _products.indexWhere((p) => p.id == product.id);
      if (index >= 0) {
        _products[index] = product;
        notifyListeners();
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteProduct(int id) async {
    try {
      await _dbHelper.deleteProduct(id);
      _products.removeWhere((p) => p.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> addCategory(models.Category category) async {
    try {
      int id = await _dbHelper.insertCategory(category);
      category.id = id;
      _categories.add(category);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateCategory(models.Category category) async {
    try {
      await _dbHelper.updateCategory(category);
      int index = _categories.indexWhere((c) => c.id == category.id);
      if (index >= 0) {
        _categories[index] = category;
        notifyListeners();
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteCategory(int id) async {
    try {
      await _dbHelper.deleteCategory(id);
      _categories.removeWhere((c) => c.id == id);
      // Also remove categoryId from products in this category
      for (var product in _products) {
        if (product.categoryId == id) {
          product.categoryId = null;
          await _dbHelper.updateProduct(product);
        }
      }
      await loadProducts(); // Reload to reflect changes
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  List<Product> getProductsByCategory(int? categoryId) {
    if (categoryId == null) return _products;
    return _products
        .where((product) => product.categoryId == categoryId)
        .toList();
  }

  models.Category? getCategoryById(int id) {
    return _categories.firstWhere((category) => category.id == id);
  }

  Product? getProductById(int id) {
    return _products.firstWhere((product) => product.id == id);
  }

  List<Product> searchProducts(String query) {
    if (query.isEmpty) return _products;
    return _products
        .where(
          (product) =>
              product.name.toLowerCase().contains(query.toLowerCase()) ||
              (product.barcode?.toLowerCase().contains(query.toLowerCase()) ??
                  false),
        )
        .toList();
  }
}
