import 'package:flutter/material.dart';

void main() {
  runApp(const MiniCatalogApp());
}

class MiniCatalogApp extends StatelessWidget {
  const MiniCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Catalog Application',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// --- PRODUCT DATA MODEL ---
class Product {
  final String name;
  final String price;
  final List<String> images; 
  final String description;
  final List<String> colors; 
  final List<String> sizes; 

  const Product({
    required this.name, 
    required this.price, 
    required this.images,
    required this.description,
    required this.colors,
    required this.sizes,
  });

  // Simulation of fromJson mapping for simulation API structures
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name']!,
      price: json['price']!,
      images: List<String>.from(json['images']),
      description: json['description']!,
      colors: List<String>.from(json['colors']),
      sizes: List<String>.from(json['sizes']),
    );
  }
}

// --- CART ITEM MODEL ---
class CartItem {
  final Product product;
  final String selectedColor;
  final String selectedSize;
  int quantity;

  CartItem({
    required this.product, 
    required this.selectedColor, 
    required this.selectedSize, 
    this.quantity = 1,
  });
}

// --- MAIN HOME SCREEN ---
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Simulated raw API data repository using official Apple configurations
  final List<Map<String, dynamic>> rawApiData = const [
    {
      'name': 'iPhone 15 Pro',
      'price': '999 \$',
      'images': [
        'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=500',
        'https://images.unsplash.com/photo-1510557880182-3d4d3cba35a5?w=500'
      ],
      'description': 'Experience the ultimate power with the iPhone 15 Pro. Forged in aerospace-grade titanium, driven by the groundbreaking A17 Pro chip, features a customizable Action button and an advanced 48MP camera architecture.',
      'colors': ['Natural Titanium', 'Blue Titanium', 'White Titanium', 'Black Titanium'],
      'sizes': ['128GB', '256GB', '512GB', '1TB']
    },
    {
      'name': 'Macbook Pro 14',
      'price': '1599 \$',
      'images': [
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500',
        'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=500'
      ],
      'description': 'The 14-inch MacBook Pro blasts forward with M3 architecture. Boasting a magnificent Liquid Retina XDR display and phenomenal multi-core professional efficiency built for engineering workloads.',
      'colors': ['Space Black', 'Silver'],
      'sizes': ['M3 Standard', 'M3 Pro', 'M3 Max']
    },
    {
      'name': 'iPad Air',
      'price': '599 \$',
      'images': [
        'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=500',
        'https://images.unsplash.com/photo-1589739900243-4b52cd9b104e?w=500'
      ],
      'description': 'Light, bright, and full of infinite power. Supercharged by the blazing-fast Apple M2 chip, making multitasking and structural blueprint note-taking effortless.',
      'colors': ['Space Gray', 'Blue', 'Purple', 'Starlight'],
      'sizes': ['128GB', '256GB', '512GB', '1TB']
    },
    {
      'name': 'Apple Watch Ultra',
      'price': '799 \$',
      'images': [
        'https://images.unsplash.com/photo-1434494878577-86c23bcb06b9?w=500',
        'https://images.unsplash.com/photo-1508685096489-7aacd43bd3b1?w=500'
      ],
      'description': 'Built for extreme adventure and precision dual-frequency GPS metrics. Features an ultra-rugged 49mm aerospace titanium case and specialized sports structural bands.',
      'colors': ['Alpine Loop', 'Trail Loop', 'Ocean Band'],
      'sizes': ['49mm Titanium Case']
    },
    {
      'name': 'AirPods Max',
      'price': '549 \$',
      'images': [
        'https://images.unsplash.com/photo-1613040809024-b4ef7ba99bc3?w=500',
        'https://images.unsplash.com/photo-1546435770-a3e426bf472b?w=500'
      ],
      'description': 'Masterful blend of exhilarating high-fidelity acoustic performance and personalized Spatial Audio engine enclosed in a pristine aluminum architecture.',
      'colors': ['Space Gray', 'Silver', 'Sky Blue', 'Pink', 'Green'],
      'sizes': ['Standard One-Size']
    },
    {
      'name': 'HomePod Mini',
      'price': '99 \$',
      'images': [
        'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=500',
        'https://images.unsplash.com/photo-1589492477829-5e65395b66cc?w=500'
      ],
      'description': 'Jam-packed with modern architectural audio innovation, this 3.3-inch compact acoustic sphere provides premium 360-degree high-fidelity home intelligence.',
      'colors': ['Space Gray', 'White', 'Blue', 'Yellow', 'Orange'],
      'sizes': ['Compact Home-Size']
    }
  ];

  List<Product> products = [];
  List<Product> filteredProducts = []; 
  List<CartItem> cartItems = []; 
  
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    products = rawApiData.map((json) => Product.fromJson(json)).toList();
    filteredProducts = products; 
  }

  // Filter products locally based on search query
  void filterProducts(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredProducts = products;
      } else {
        filteredProducts = products
            .where((product) => product.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  // Calculate total distinct item quantity inside the cart badge
  int get totalCartItemCount {
    int total = 0;
    for (var item in cartItems) {
      total += item.quantity;
    }
    return total;
  }

  // Handle unique item combinations (Name + Color + Size) inside state management
  void addProductToCart(Product product, String color, String size) {
    setState(() {
      final existingItemIndex = cartItems.indexWhere((item) => 
        item.product.name == product.name && 
        item.selectedColor == color && 
        item.selectedSize == size
      );
      
      if (existingItemIndex != -1) {
        cartItems[existingItemIndex].quantity++;
      } else {
        cartItems.add(CartItem(product: product, selectedColor: color, selectedSize: size));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Discover',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined, size: 28),
                onPressed: () async {
                  // Await navigation callback to sync state changes back from CartScreen
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CartScreen(cartList: cartItems),
                    ),
                  );
                  setState(() {}); 
                },
              ),
              if (totalCartItemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      '$totalCartItemCount',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _searchController,
              onChanged: filterProducts,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: _searchController.text.isNotEmpty 
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          _searchController.clear();
                          filterProducts('');
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.bolt, size: 30, color: Colors.blue),
                  SizedBox(width: 15),
                  Text(
                    'NEW ARRIVALS',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            
            Expanded(
              child: filteredProducts.isEmpty
                  ? const Center(child: Text('No products found.', style: TextStyle(fontSize: 16, color: Colors.grey)))
                  : GridView.builder(
                      itemCount: filteredProducts.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.70, 
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];
                        return GestureDetector(
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetailScreen(
                                  product: product,
                                  onAddToCart: (color, size) {
                                    addProductToCart(product, color, size);
                                  },
                                ),
                              ),
                            );
                            setState(() {});
                          },
                          child: Card(
                            elevation: 2,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[50],
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                      child: Image.network(
                                        product.images[0], 
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return const Icon(Icons.image_not_supported, size: 50, color: Colors.grey);
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.name,
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        product.price,
                                        style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- PRODUCT DETAIL SCREEN ---
class ProductDetailScreen extends StatefulWidget {
  final Product product;
  final Function(String color, String size) onAddToCart;

  const ProductDetailScreen({super.key, required this.product, required this.onAddToCart});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String? selectedColor;
  String? selectedSize;
  bool showValidationError = false; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 280,
              width: double.infinity,
              color: Colors.grey[50],
              child: Stack(
                children: [
                  PageView.builder(
                    itemCount: widget.product.images.length,
                    itemBuilder: (context, index) {
                      return Image.network(
                        widget.product.images[index],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.image_not_supported, size: 100, color: Colors.grey);
                        },
                      );
                    },
                  ),
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black54, 
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.swipe, size: 14, color: Colors.white),
                          SizedBox(width: 4),
                          Text(
                            'Swipe to view details',
                            style: TextStyle(color: Colors.white, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.name,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.product.price,
                    style: const TextStyle(fontSize: 22, color: Colors.blue, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  
                  const Text('Select Color', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: widget.product.colors.map((color) {
                      final isSelected = selectedColor == color;
                      return ChoiceChip(
                        label: Text(color),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            selectedColor = selected ? color : null;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),

                  const Text('Select Option / Size', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: widget.product.sizes.map((size) {
                      final isSelected = selectedSize == size;
                      return ChoiceChip(
                        label: Text(size),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            selectedSize = selected ? size : null;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Description',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.product.description,
                    style: const TextStyle(color: Colors.black87, fontSize: 15, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  
                  // Validation message if options are missing before cart injection
                  if (showValidationError)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline, color: Colors.red, size: 18),
                          const SizedBox(width: 6),
                          Text(
                            'Please select both Color and Size option!',
                            style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.w600, fontSize: 13),
                          ),
                        ],
                      ),
                    ),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        if (selectedColor == null || selectedSize == null) {
                          setState(() {
                            showValidationError = true;
                          });
                        } else {
                          setState(() {
                            showValidationError = false;
                          });
                          widget.onAddToCart(selectedColor!, selectedSize!);
                          Navigator.pop(context); 
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${widget.product.name} ($selectedColor | $selectedSize) added to cart!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
                      child: const Text('Add to Cart', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- CART SCREEN ---
class CartScreen extends StatefulWidget {
  final List<CartItem> cartList;

  const CartScreen({super.key, required this.cartList});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: widget.cartList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_bag_outlined, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Your cart is empty',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600], fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.cartList.length,
                    itemBuilder: (context, index) {
                      final item = widget.cartList[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(item.product.images[0], width: 55, height: 55, fit: BoxFit.cover),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${item.selectedColor} / ${item.selectedSize}', 
                                      style: TextStyle(color: Colors.grey[600], fontSize: 12, fontWeight: FontWeight.w500),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(item.product.price, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              
                              // Quantity controller actions (Up/Down arrow parameters)
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.keyboard_arrow_down, size: 22, color: Colors.grey),
                                    onPressed: () {
                                      setState(() {
                                        if (item.quantity > 1) {
                                          item.quantity--;
                                        } else {
                                          widget.cartList.removeAt(index);
                                        }
                                      });
                                    },
                                  ),
                                  Text(
                                    '${item.quantity}',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.keyboard_arrow_up, size: 22, color: Colors.grey),
                                    onPressed: () {
                                      setState(() {
                                        item.quantity++;
                                      });
                                    },
                                  ),
                                ],
                              ),
                              
                              // Single product deletion method
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.red, size: 22),
                                onPressed: () {
                                  setState(() {
                                    final removedName = item.product.name;
                                    widget.cartList.removeAt(index);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('$removedName removed from cart!'),
                                        backgroundColor: Colors.redAccent,
                                      ),
                                    );
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Proceeding to checkout...'), backgroundColor: Colors.blue),
                        );
                      },
                      child: const Text('Checkout', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}