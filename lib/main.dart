import 'package:flutter/material.dart';

void main() {
  runApp(const FoodEatsApp());
}

class FoodEatsApp extends StatelessWidget {
  const FoodEatsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Eats',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        primaryColor: const Color(0xFFD66D23),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const MainNavigationController(),
    );
  }
}

// Simple internal data structure for the UI mock items
class FoodItem {
  final String name;
  final String restaurant;
  final double price;
  final String imageUrl;
  int quantity;
  bool isInCart;

  FoodItem({
    required String name,
    required String restaurant,
    required double price,
    required String imageUrl,
  })  : name = name,
        restaurant = restaurant,
        price = price,
        imageUrl = imageUrl,
        quantity = 1,
        isInCart = false;
}

class MainNavigationController extends StatefulWidget {
  const MainNavigationController({Key? key}) : super(key: key);

  @override
  State<MainNavigationController> createState() => _MainNavigationControllerState();
}

class _MainNavigationControllerState extends State<MainNavigationController> {
  // Navigation State
  // 1: Splash, 2: Login, 3: Register, 4: Home, 5: ProductDetails, 6: Cart, 7: Checkout, 8: ConfirmOrder
  int _currentScreen = 1;
  int _bottomNavIndex = 0;

  // Global Mock Database Items
  final List<FoodItem> _availableItems = [
    FoodItem(
      name: 'Egg Salad',
      restaurant: 'Greenery Cafe',
      price: 5.00,
      imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=600&h=400&q=80',
    ),
    FoodItem(
      name: 'Grilled Salmon',
      restaurant: 'The Nautilus',
      price: 15.00,
      imageUrl: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?auto=format&fit=crop&w=300&q=80',
    ),
  ];

  // Pointer targeting which item is actively being inspected on Screen 5 (Product Details)
  int _selectedProductIndex = 1;
  final double _deliveryFee = 50.00;

  void _navigateTo(int screenIndex) {
    setState(() {
      _currentScreen = screenIndex;
      if (screenIndex == 4) _bottomNavIndex = 0;
      if (screenIndex == 6) _bottomNavIndex = 2;
    });
  }

  double _calculateCartSubtotal() {
    double total = 0.0;
    for (var item in _availableItems) {
      if (item.isInCart) {
        total += (item.price * item.quantity);
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: _currentScreen != 1 && _currentScreen != 8,
        bottom: false,
        child: _buildActiveScreen(),
      ),
      bottomNavigationBar: _shouldShowBottomBar() ? _buildBottomNavigationBar() : null,
    );
  }

  bool _shouldShowBottomBar() {
    return [4, 5, 6, 7].contains(_currentScreen);
  }

  Widget _buildActiveScreen() {
    switch (_currentScreen) {
      case 1:
        return _buildSplashScreen();
      case 2:
        return _buildLoginScreen();
      case 3:
        return _buildRegisterScreen();
      case 4:
        return _buildHomeScreen();
      case 5:
        return _buildProductDetailsScreen();
      case 6:
        return _buildCartScreen();
      case 7:
        return _buildCheckoutScreen();
      case 8:
        return _buildConfirmOrderScreen();
      default:
        return _buildSplashScreen();
    }
  }

  // ==========================================
  // SCREEN 1: SPLASH
  // ==========================================
  Widget _buildSplashScreen() {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage('https://images.unsplash.com/photo-1556910103-1c02745aae4d?auto=format&fit=crop&w=800&q=80'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(color: Colors.black.withOpacity(0.55)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 3),
              const Text(
                'FOOD\nEATS',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Simple, clear\nfood ordering',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                  height: 1.4,
                ),
              ),
              const Spacer(flex: 4),
              ElevatedButton(
                onPressed: () => _navigateTo(2),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD66D23),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 0,
                ),
                child: const Text('GET STARTED', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => _navigateTo(3),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFD66D23), width: 2),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('REGISTER', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==========================================
  // SCREEN 2: LOGIN
  // ==========================================
  Widget _buildLoginScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black, size: 24),
            onPressed: () => _navigateTo(1),
          ),
          const SizedBox(height: 40),
          const Text('LOGIN', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 60),
          _buildInputField(label: 'EMAIL', hint: 'johndoe@email.com'),
          const SizedBox(height: 24),
          _buildInputField(label: 'PASSWORD', hint: 'Password', isPassword: true),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text('Forgot Password', style: TextStyle(color: Colors.black45, fontSize: 13)),
            ),
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _navigateTo(4),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD66D23),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: const Text('LOGIN', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Don't have an account? ", style: TextStyle(color: Colors.black45)),
              GestureDetector(
                onTap: () => _navigateTo(3),
                child: const Text('Register', style: TextStyle(color: Color(0xFFD66D23), fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================
  // SCREEN 3: REGISTER
  // ==========================================
  Widget _buildRegisterScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black, size: 24),
            onPressed: () => _navigateTo(1),
          ),
          const SizedBox(height: 30),
          const Text('Register', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 40),
          _buildInputField(label: 'FULL NAME', hint: 'Mohammad Tahmid'),
          const SizedBox(height: 20),
          _buildInputField(label: 'EMAIL', hint: 'mohammadtahmid@email.com'),
          const SizedBox(height: 20),
          _buildInputField(label: 'PHONE', hint: '+00 123 456 7890'),
          const SizedBox(height: 20),
          _buildInputField(label: 'PASSWORD', hint: 'Password', isPassword: true),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _navigateTo(4),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD66D23),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: const Text('REGISTER', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Already have an account? ", style: TextStyle(color: Colors.black45)),
              GestureDetector(
                onTap: () => _navigateTo(2),
                child: const Text('Login', style: TextStyle(color: Color(0xFFD66D23), fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================
  // SCREEN 4: HOME
  // ==========================================
  Widget _buildHomeScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: const TextSpan(
                  text: 'Hello, ',
                  style: TextStyle(color: Colors.black87, fontSize: 20),
                  children: [
                    TextSpan(text: 'TAHMID!', style: TextStyle(color: Color(0xFFD66D23), fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const Row(
                children: [
                  Text('HOME', style: TextStyle(color: Color(0xFFD66D23), fontWeight: FontWeight.bold, fontSize: 12)),
                  SizedBox(width: 4),
                  Icon(Icons.location_on_outlined, color: Color(0xFFD66D23), size: 18),
                ],
              )
            ],
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFD66D23),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('use code on\ncheckout', style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.3)),
                      SizedBox(height: 6),
                      Text('NEW50', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('GET 50% AS', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w300)),
                      Text('A Joining Bonus', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text('Recommended for you', style: TextStyle(fontSize: 14, color: Colors.black54, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildFoodCard(
                  itemIndex: 0,
                  onTap: () {
                    setState(() => _selectedProductIndex = 0);
                    _navigateTo(5);
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildFoodCard(
                  itemIndex: 1,
                  onTap: () {
                    setState(() => _selectedProductIndex = 1);
                    _navigateTo(5);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          const Text('RESTAURANTS', style: TextStyle(fontSize: 13, color: Colors.black45, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildBrandCircle('M', Colors.amber, Colors.red),
              _buildBrandCircle('◆', Colors.blue, Colors.white),
              _buildBrandCircle('BK', Colors.brown, Colors.amber),
              _buildBrandCircle('🍕', Colors.redAccent, Colors.white),
            ],
          ),
          const SizedBox(height: 28),
          const Text('POPULAR IN YOUR AREA', style: TextStyle(fontSize: 13, color: Colors.black45, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
        ],
      ),
    );
  }

  Widget _buildFoodCard({required int itemIndex, required VoidCallback onTap}) {
    final item = _availableItems[itemIndex];
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // Allow the card height to scale naturally based on content padding
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Prevents vertical unbound flexing issues
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                      item.imageUrl,
                      height: 105, // Adjusted slightly from 120 for cross-device safety
                      width: double.infinity,
                      fit: BoxFit.cover
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Icon(
                    item.isInCart ? Icons.favorite : Icons.favorite_border,
                    color: item.isInCart ? const Color(0xFFD66D23) : Colors.white.withOpacity(0.9),
                    size: 18,
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis, // Safe text truncation if font is large
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                          '\$ ${item.price.toStringAsFixed(2)}',
                          style: const TextStyle(color: Color(0xFFD66D23), fontWeight: FontWeight.bold, fontSize: 12)
                      ),
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: item.isInCart ? const Color(0xFF3CDA7C) : const Color(0xFFD66D23),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Icon(
                          item.isInCart ? Icons.check : Icons.shopping_basket,
                          color: Colors.white,
                          size: 13,
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildBrandCircle(String text, Color bg, Color textCol) {
    return Container(
      height: 60,
      width: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Center(
        child: Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
          child: Center(child: Text(text, style: TextStyle(color: textCol, fontWeight: FontWeight.bold, fontSize: 16))),
        ),
      ),
    );
  }

  // ==========================================
  // SCREEN 5: PRODUCT DETAILS
  // ==========================================
  Widget _buildProductDetailsScreen() {
    final item = _availableItems[_selectedProductIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Image.network(
              item.imageUrl,
              height: 260,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned(
              top: 16,
              left: 16,
              child: CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.3),
                child: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.white), onPressed: () => _navigateTo(4)),
              ),
            ),
            Positioned(
              top: 16,
              right: 16,
              child: CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.3),
                child: const Icon(Icons.more_horiz, color: Colors.white),
              ),
            ),
            Positioned(
              bottom: 12,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 16, height: 4, decoration: BoxDecoration(color: const Color(0xFFD66D23), borderRadius: BorderRadius.circular(2))),
                  const SizedBox(width: 4),
                  Container(width: 8, height: 4, decoration: BoxDecoration(color: Colors.white70, borderRadius: BorderRadius.circular(2))),
                  const SizedBox(width: 4),
                  Container(width: 8, height: 4, decoration: BoxDecoration(color: Colors.white70, borderRadius: BorderRadius.circular(2))),
                ],
              ),
            )
          ],
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
                        const SizedBox(height: 6),
                        Text(item.restaurant, style: const TextStyle(fontSize: 15, color: Color(0xFFD66D23), fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const Row(
                      children: [
                        Icon(Icons.access_time, color: Color(0xFFD66D23), size: 18),
                        SizedBox(width: 4),
                        Text('34 mins', style: TextStyle(color: Color(0xFFD66D23), fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 24),
                const Text('DESCRIPTION', style: TextStyle(fontSize: 11, color: Colors.black45, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                const SizedBox(height: 8),
                const Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      'Non odit iusto delectus maxime sit placeat voluptatum dolorem. Dolores quos rerum iusto. Beatae totam ab veritatis aliquid tenetur qui ut. Quia ut dolorum enim et. Exercitationem occaecati eum est ex qui harum aliquam.',
                      style: TextStyle(color: Colors.black38, fontSize: 13, height: 1.5),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('QUANTITY', style: TextStyle(fontSize: 11, color: Color(0xFFD66D23), fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(color: Colors.grey.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, size: 16, color: Color(0xFFD66D23)),
                                onPressed: () { if (item.quantity > 1) setState(() => item.quantity--); },
                              ),
                              Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                              IconButton(
                                icon: const Icon(Icons.add, size: 16, color: Color(0xFFD66D23)),
                                onPressed: () => setState(() => item.quantity++),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text('SUB TOTAL', style: TextStyle(fontSize: 11, color: Colors.black54, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Text('\$ ${(item.price * item.quantity).toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFFD66D23))),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() => item.isInCart = true);
                      _navigateTo(6);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD66D23),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: const Text('ADD TO CART', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  // ==========================================
  // SCREEN 6: CART
  // ==========================================
  Widget _buildCartScreen() {
    final cartItems = _availableItems.where((element) => element.isInCart).toList();
    double subtotal = _calculateCartSubtotal();

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('CART', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 32),
          if (cartItems.isEmpty)
            const Expanded(
              child: Center(
                child: Text('Your basket is empty.\nGo back to Home to add delicious items!',
                    textAlign: TextAlign.center, style: TextStyle(color: Colors.black38, fontSize: 15)),
              ),
            )
          else
            Expanded(
              child: ListView.separated(
                itemCount: cartItems.length,
                separatorBuilder: (context, index) => const SizedBox(height: 24),
                itemBuilder: (context, index) {
                  final item = cartItems[index];
                  return Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(item.imageUrl, width: 70, height: 70, fit: BoxFit.cover),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            const SizedBox(height: 12),
                            Text('\$ ${(item.price * item.quantity).toStringAsFixed(2)}', style: const TextStyle(color: Color(0xFFD66D23), fontWeight: FontWeight.bold, fontSize: 16)),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                item.isInCart = false;
                                item.quantity = 1;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                              child: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
                            ),
                          ),
                          const SizedBox(height: 10),
                          DropdownButton<int>(
                            value: item.quantity,
                            underline: const SizedBox(),
                            icon: const Icon(Icons.keyboard_arrow_down, size: 16),
                            style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
                            items: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10].map((int dynamicVal) {
                              return DropdownMenuItem<int>(value: dynamicVal, child: Text('$dynamicVal '));
                            }).toList(),
                            onChanged: (val) { if (val != null) setState(() => item.quantity = val); },
                          )
                        ],
                      )
                    ],
                  );
                },
              ),
            ),
          const Divider(height: 40),
          const Text('TOTAL', style: TextStyle(fontSize: 13, color: Colors.black45, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text('\$ ${subtotal.toStringAsFixed(2)}', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFFD66D23))),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: cartItems.isEmpty ? null : () => _navigateTo(7),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD66D23),
                disabledBackgroundColor: Colors.grey[300],
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: const Text('PROCEED TO CHECKOUT', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  // ==========================================
  // SCREEN 7: CHECKOUT
  // ==========================================
  Widget _buildCheckoutScreen() {
    double computedTotal = _calculateCartSubtotal() + _deliveryFee;

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
            onPressed: () => _navigateTo(6),
          ),
          const SizedBox(height: 20),
          const Text('CHECKOUT', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 48),
          const Text('PRICE', style: TextStyle(fontSize: 11, color: Colors.black45, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text('\$ ${computedTotal.toStringAsFixed(2)}', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFFD66D23))),
          const SizedBox(height: 36),
          _buildCheckoutRowItem(title: 'DELIVER TO', subtitle: 'Home'),
          const SizedBox(height: 36),
          _buildCheckoutRowItem(title: 'PAYMENT METHOD', subtitle: 'XXXX XXXX XXXX 2538'),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _navigateTo(8),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD66D23),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: const Text('CONFIRM ORDER', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCheckoutRowItem({required String title, required String subtitle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 11, color: Colors.black45, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(subtitle, style: const TextStyle(fontSize: 14, color: Colors.black87, fontWeight: FontWeight.w500)),
            const Text('Change', style: TextStyle(color: Color(0xFFD66D23), fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        )
      ],
    );
  }

  // ==========================================
  // SCREEN 8: CONFIRM ORDER
  // ==========================================
  Widget _buildConfirmOrderScreen() {
    return Container(
      color: const Color(0xFF3CDA7C),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          const Text(
            'ORDER CONFIRMED!',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 0.5),
          ),
          const SizedBox(height: 40),
          Container(
            height: 160,
            width: 160,
            decoration: const BoxDecoration(
              color: Color(0xFF8CEAB2),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text('🚀', style: TextStyle(fontSize: 64)),
            ),
          ),
          const SizedBox(height: 40),
          Text(
            'Hang on Tight! We\'ve received your order and we\'ll bring it to you ASAP!',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14, height: 1.5),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  for (var element in _availableItems) {
                    element.isInCart = false;
                    element.quantity = 1;
                  }
                });
                _navigateTo(4);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                elevation: 0,
              ),
              child: const Text('TRACK MY ORDER', style: TextStyle(color: Color(0xFF3CDA7C), fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInputField({required String label, required String hint, bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFFD66D23), fontWeight: FontWeight.bold, letterSpacing: 0.5)),
        const SizedBox(height: 8),
        TextField(
          obscureText: isPassword,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.black.withOpacity(0.25), fontSize: 14),
            filled: true,
            fillColor: Colors.grey.withOpacity(0.06),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            suffixIcon: isPassword ? const Icon(Icons.visibility_off_outlined, color: Color(0xFFD66D23), size: 20) : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _bottomNavIndex,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: const Color(0xFFD66D23),
      unselectedItemColor: Colors.black38,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      onTap: (index) {
        setState(() => _bottomNavIndex = index);
        if (index == 0) _navigateTo(4);
        if (index == 2) _navigateTo(6);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_basket_outlined), activeIcon: Icon(Icons.shopping_basket), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
      ],
    );
  }
}