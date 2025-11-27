import '../database/database_helper.dart';
import '../models/product.dart';
import '../models/category.dart';

class SampleData {
  static Future<void> initializeSampleData() async {
    final dbHelper = DatabaseHelper();

    // Check if data already exists
    final categories = await dbHelper.getCategories();
    if (categories.isNotEmpty) return; // Data already initialized

    // Add sample categories
    final foodCategory = Category(
      name: 'Food & Beverages',
      description: 'Food items and drinks',
    );
    final electronicsCategory = Category(
      name: 'Electronics',
      description: 'Electronic devices and accessories',
    );
    final clothingCategory = Category(
      name: 'Clothing',
      description: 'Clothing and fashion items',
    );

    await dbHelper.insertCategory(foodCategory);
    await dbHelper.insertCategory(electronicsCategory);
    await dbHelper.insertCategory(clothingCategory);

    // Add sample products
    final products = [
      Product(
        name: 'Nasi Goreng',
        price: 15000,
        stock: 50,
        categoryId: 1,
        description: 'Fried rice with vegetables and egg',
      ),
      Product(
        name: 'Ayam Bakar',
        price: 25000,
        stock: 30,
        categoryId: 1,
        description: 'Grilled chicken with spices',
      ),
      Product(
        name: 'Es Teh Manis',
        price: 5000,
        stock: 100,
        categoryId: 1,
        description: 'Sweet iced tea',
      ),
      Product(
        name: 'Kopi Hitam',
        price: 8000,
        stock: 80,
        categoryId: 1,
        description: 'Black coffee',
      ),
      Product(
        name: 'USB Cable',
        price: 25000,
        stock: 20,
        categoryId: 2,
        description: 'Type-C USB cable for charging',
      ),
      Product(
        name: 'Wireless Mouse',
        price: 75000,
        stock: 15,
        categoryId: 2,
        description: 'Bluetooth wireless mouse',
      ),
      Product(
        name: 'T-Shirt',
        price: 50000,
        stock: 25,
        categoryId: 3,
        description: 'Cotton t-shirt, various sizes',
      ),
      Product(
        name: 'Jeans',
        price: 150000,
        stock: 10,
        categoryId: 3,
        description: 'Denim jeans pants',
      ),
    ];

    for (final product in products) {
      await dbHelper.insertProduct(product);
    }
  }
}
