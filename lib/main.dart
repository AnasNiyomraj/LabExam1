import 'package:flutter/material.dart';
import 'models/product.dart';
import 'screens/onboarding_screen.dart';
import 'screens/product_list_screen.dart';
import 'screens/add_product_screen.dart';
import 'screens/product_details_screen.dart';
import 'screens/edit_product_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;
  bool _showOnboarding = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Manager',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: _showOnboarding
          ? OnboardingScreen(
              onComplete: () {
                setState(() {
                  _showOnboarding = false;
                });
              },
            )
          : ProductManagementApp(
              isDarkMode: _isDarkMode,
              onThemeChanged: (bool isDark) {
                setState(() {
                  _isDarkMode = isDark;
                });
              },
            ),
    );
  }
}

class ProductManagementApp extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool)? onThemeChanged;

  const ProductManagementApp({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<ProductManagementApp> createState() => _ProductManagementAppState();
}

class _ProductManagementAppState extends State<ProductManagementApp> {
  late List<Product> products = [
    Product(
      id: '1',
      name: 'Laptop',
      price: 25000,
      category: 'Electronics',
      quantity: 5,
    ),
    Product(
      id: '2',
      name: 'Mouse',
      price: 500,
      category: 'Accessories',
      quantity: 20,
    ),
  ];

  void _addProduct(Product product) {
    setState(() {
      products.add(product);
    });
  }

  void _removeProduct(int index) {
    setState(() {
      products.removeAt(index);
    });
  }

  void _updateProduct(Product updatedProduct) {
    setState(() {
      final index = products.indexWhere((p) => p.id == updatedProduct.id);
      if (index != -1) {
        products[index] = updatedProduct;
      }
    });
  }

  void _reorderProducts(List<Product> reorderedProducts) {
    setState(() {
      products = reorderedProducts;
    });
  }

  void _toggleTheme() {
    widget.onThemeChanged?.call(!widget.isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Manager'),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
          ),
          onPressed: _toggleTheme,
          tooltip: widget.isDarkMode ? 'Light Mode' : 'Dark Mode',
        ),
      ),
      body: Navigator(
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(
                builder: (context) => ProductListScreen(
                  products: products,
                  onAddProduct: _addProduct,
                  onRemoveProduct: _removeProduct,
                  onReorderProducts: _reorderProducts,
                ),
              );
            case '/add':
              return MaterialPageRoute(
                builder: (context) => AddProductScreen(
                  onProductAdded: _addProduct,
                ),
              );
            case '/details':
              final product = settings.arguments as Product;
              return MaterialPageRoute(
                builder: (context) => ProductDetailsScreen(product: product),
              );
            case '/edit':
              final product = settings.arguments as Product;
              return MaterialPageRoute(
                builder: (context) => EditProductScreen(
                  product: product,
                  onSave: _updateProduct,
                ),
              );
            default:
              return MaterialPageRoute(
                builder: (context) => ProductListScreen(
                  products: products,
                  onAddProduct: _addProduct,
                  onRemoveProduct: _removeProduct,
                  onReorderProducts: _reorderProducts,
                ),
              );
          }
        },
      ),
    );
  }
}
