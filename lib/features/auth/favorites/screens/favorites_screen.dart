import 'package:exercise_projects/features/auth/favorites/screens/profile_screen.dart';
import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A2724), 
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Favorites", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.grid_view_rounded, color: Colors.white70),
          onPressed: () {},
        ),
    actions: [
  GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ProfileScreen(),
        ),
      );
    },
    child: Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(
          'assets/images/per.png',
          width: 35,
          height: 35,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            width: 35,
            height: 35,
            color: const Color(0xFF1C2222),
            child: const Icon(Icons.person, color: Colors.white, size: 20),
          ),
        ),
      ),
    ),
  ),
],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Column(
          children: [
            _buildCoffeeCard(),
            const SizedBox(height: 25),
            _buildCoffeeCard(),
            const SizedBox(height: 30),
          ],
        ),
      ),
      
    );
  }
  

  Widget _buildCoffeeCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
       
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF141921),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Stack(
                children: [
               
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                    child: Image.asset(
                      'assets/images/co2.png',
                      height: 380,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 380,
                        color: const Color(0xFF21262E),
                        child: const Center(child: Icon(Icons.coffee, color: Colors.grey, size: 50)),
                      ),
                    ),
                  ),

           
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF21262E).withOpacity(0.8),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.favorite, color: Color(0xFFED4545), size: 20),
                    ),
                  ),

                
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.65),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                        
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Cappuccino",
                                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 2),
                                const Text(
                                  "With Steamed Milk",
                                  style: TextStyle(color: Colors.grey, fontSize: 12),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    const Icon(Icons.star, color: Color(0xFFD4AF37), size: 16),
                                    const SizedBox(width: 4),
                                    const Text("4.5", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                                    const SizedBox(width: 2),
                                    Text("(6,879)", style: TextStyle(color: Colors.grey[400], fontSize: 11)),
                                  ],
                                ),
                              ],
                            ),
                          ),

                         
                          Row(
                            children: [
                              _buildSmallIcon(Icons.coffee, "Coffee"),
                              const SizedBox(width: 10),
                              _buildSmallIcon(Icons.water_drop, "Milk"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

    
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF141921),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text(
            "Medium Roasted",
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ),

        const SizedBox(height: 14),

       
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Description",
            style: TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 6),
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Cappuccino is a latte made with more foam than steamed milk, often with a sprinkle of cocoa powder or cinnamon on top.",
            style: TextStyle(color: Colors.white, fontSize: 13, height: 1.4),
          ),
        ),
      ],
    );
  }
  
  Widget _buildSmallIcon(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0C0F14),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFFD4AF37), size: 18),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 9)),
        ],
      ),
    );
  }
}