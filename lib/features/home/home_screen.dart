import 'package:exercise_projects/features/auth/favorites/screens/cart_screen.dart';
import 'package:exercise_projects/features/auth/favorites/screens/favorites_screen.dart';
import 'package:flutter/material.dart';
import 'bean_details_screen.dart';
import 'coffee_details_screen.dart';
import 'cobon_screen.dart';




class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final List<Widget> _screens =[
    const Center(child: Text('Home')),
     const CartScreen(),
      const FavoritesScreen(),
       const CobonScreen(),
  ];
  final List<String> _categories = [
    "All",
    "Cappuccino",
    "Espresso",
    "Americano",
    "Macchiato",
  ];
  int _selectedCategoryIndex = 0;
  final List<String> _banners = [
    'assets/images/home1.png',
    'assets/images/per.png',
  ];
  final List<Map<String, String>> _beanProducts = [
    {
      "name": "Robusta Beans",
      "desc": "Medium Roasted",
      "price": "\$4.20",
      "image": "assets/images/coffe1.png",
    },
    {
      "name": "Arabica Beans",
      "desc": "Light Roasted",
      "price": "\$4.80",
      "image": "assets/images/coffe1.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFF0A2724,
      ),
      bottomNavigationBar: BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      
      },

      type: BottomNavigationBarType.fixed,
      backgroundColor: const Color(0xFF0A2724),
      selectedItemColor: const Color(0xFFD4AF37),
      unselectedItemColor: Colors.white38,
      showSelectedLabels: false,
      showUnselectedLabels: false,
   

       
 
     
      items: [
        BottomNavigationBarItem(
          icon: Icon(_currentIndex == 0 ? Icons.home : Icons.home_outlined),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(_currentIndex == 1 ? Icons.shopping_bag : Icons.shopping_bag_outlined),
          label: 'Cart',
        ),
        BottomNavigationBarItem(
          icon: Icon(_currentIndex == 2 ? Icons.favorite : Icons.favorite_border),
          label: 'Favorite',
        ),
        BottomNavigationBarItem(
          icon: Icon(_currentIndex == 3 ? Icons.local_offer : Icons.local_offer_outlined),
          label: 'Offers',
        ),
      ],
    ),
      body:
      _currentIndex !=0 ? _screens[_currentIndex]:
       SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Best Coffee For You",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6B941),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Text(
                          "256",
                          style: TextStyle(
                            color: Color(0xFF062321),
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.monetization_on,
                          color: Color(0xFF0A2724),
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(
                    0xFF133B37,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Find Your Coffee...",
                    hintStyle: TextStyle(color: Colors.white54, fontSize: 14),
                    prefixIcon: Icon(Icons.search, color: Colors.white54),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),

              const SizedBox(height: 24),
              SizedBox(
                height: 38,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    bool isSelected = _selectedCategoryIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategoryIndex = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFD4AF37)
                              : const Color(
                                  0xFF163E3A,
                                ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _categories[index],
                          style: TextStyle(
                            color: isSelected
                                ? const Color(0xFF0A2724)
                                : Colors.white70,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),
              SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,

                  itemCount: _banners.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: MediaQuery.of(context).size.width * 0.87,

                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          image: AssetImage(_banners[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 24),


              const Text(
                "Coffee beans",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

             
              GridView.builder(
                physics:
                    const NeverScrollableScrollPhysics(), 
                shrinkWrap: true, 
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, 
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.75, 
                ),
                itemCount: _beanProducts.length,
                itemBuilder: (context, index) {
                  return _buildCoffeeItemCard(_beanProducts[index]);
                },
              ),
              const SizedBox(height: 24),
              const Text(
                "Cappuccino",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.7,
                ),
                itemCount: 2,
                itemBuilder: (context, index) {
                  List<Map<String, String>> cappuccinoItems = [
                    {"image": "assets/images/co2.png", "rating": "4.5"},
                    {"image": "assets/images/co2.png", "rating": "4.2"},
                  ];
                  return _buildCappuccinoCard(cappuccinoItems[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCoffeeItemCard(Map<String, String> product) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context,
        MaterialPageRoute(builder: (context)=> BeanDetailsScreen(item: product),
        ),
        );
      },


      child:Container(
        decoration: BoxDecoration(
      color: const Color(0xff163e3a),
      borderRadius: BorderRadius.circular(16),
        ),
      
    
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage(
                    product["image"]!,
                  ), 
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
      
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              product["name"]!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
       
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            child: Text(
              product["desc"]!, 
              style: const TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ),

      
          Padding(
            padding: const EdgeInsets.only(
              left: 12,
              right: 10,
              bottom: 10,
              top: 4,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  product["price"]!,
                  style: const TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD4AF37),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.add,
                    color: Color(0xFF0A2724),
                    size: 16,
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

  Widget _buildCappuccinoCard(Map<String, String> item) {
     return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CoffeeDetailsScreen(item: item),
        ),
      );
    },
    child: Container(
      decoration: BoxDecoration(
        color: const Color(0xFF163E3A),
      ),
      child: Column(

        children: [
   
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: Image.asset(item["image"]!, fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  top: 2,
                  right: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star,
                          color: Color(0xFFE6B941),
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          item["rating"]!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

    
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Cappuccino",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "With Steamed Milk",
                  style: TextStyle(color: Colors.white70, fontSize: 10),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "\$4.20",
                      style: TextStyle(
                        color: Color(0xFFD4AF37),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD4AF37),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.add,
                        size: 16,
                        color: Color(0xFF0A2724),
                      ),
                    ),
                  ],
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
