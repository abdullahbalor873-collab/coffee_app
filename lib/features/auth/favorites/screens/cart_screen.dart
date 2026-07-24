import 'package:exercise_projects/features/auth/favorites/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'order_screens.dart';

import 'payment_screen.dart';
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A2724), 
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        
        leading: IconButton(
          icon: const Icon(Icons.grid_view_rounded, color: Colors.white54),
          onPressed: () {
            Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const OrderScreens(),
      ),
            );
          
          },
        ),
        title: const Text(
          "Cart",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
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
    child: 
           
          Container(
            margin: const EdgeInsets.only(right: 16),
            child: const CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage('assets/images/per.png'),
            ),
          ),
          )
        ],
      
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
              
                _buildExpandedCartItem(),
                const SizedBox(height: 16),
               
                
                _buildSingleCartItem(
                  title: "Cappuccino",
                  subtitle: "With Steamed Milk",
                  sizeOrWeight: "M",
                  price: "\$ 6.20",
                  image: "assets/images/co2.png",
                ),
                const SizedBox(height: 16),

               
                _buildSingleCartItem(
                  title: "Robusta Beans",
                  subtitle: "From Africa",
                  sizeOrWeight: "250gm",
                  price: "\$ 6.20",
                  image: "assets/images/coffe1.png",
                ),
                const SizedBox(height: 16),
                 _buildExpandedBeansItem(),
              ],
            ),
          ),

      
          _buildBottomPaySection(context),
        ],
      ),
    );
  }


  Widget _buildExpandedCartItem() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF133B37),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset('assets/images/co2.png', width: 85, height: 85, fit: BoxFit.cover),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Cappuccino", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    const Text("With Steamed Milk", style: TextStyle(color: Colors.white, fontSize: 14,fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: const Color(0xFF0A2724), borderRadius: BorderRadius.circular(8)),
                      child: const Text("Medium Roasted", style: TextStyle(color: Colors.white, fontSize: 10,fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildSizeRow("S", "\$ 4.20"),
          _buildSizeRow("M", "\$ 4.20"),
          _buildSizeRow("L", "\$ 4.20"),
        ],
      ),
    );
  }
  Widget _buildSizeRow(String size, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 35,
            height: 30,
            alignment: Alignment.center,
           
            decoration: BoxDecoration(color: const Color(0xFF0A2724), borderRadius: BorderRadius.circular(8)),
            child: Text(size, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold,fontSize: 12)),
          ),
          Text(price, style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold,fontSize: 14)),
          Row(
            children: [
              _buildQtyButton(Icons.remove, isMinus: true),
              Container(
                width: 40,
                height: 26,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF0A2724),
                  border: Border.all(color: const Color(0xFFD4AF37), width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text("1", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              _buildQtyButton(Icons.add),
            ],
          ),
        ],
      ),
    );
  }

  
  Widget _buildSingleCartItem({required String title, required String subtitle, required String sizeOrWeight, required String price, required String image}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF133B37),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(image, width: 85, height: 85, fit: BoxFit.cover),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title, 
                  style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)
                ),
                Text(
                  subtitle, 
                  style: const TextStyle(color: Colors.white54, fontSize: 11)
                ),
                const SizedBox(height: 10),
                
             
                Row(
                  children: [
                  
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0A2724),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        sizeOrWeight, 
                        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)
                      ),
                    ),
                    const SizedBox(width: 8),
                    
                    Text(
                      price, 
                      style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 14)
                    ),
                    
                    const Spacer(),
                    
                
                    Row(
                      children: [
                        _buildQtyButton(Icons.remove),
                        Container(
                          width: 28,
                          alignment: Alignment.center,
             child: const Text(
                            "1",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ),
                        _buildQtyButton(Icons.add),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildExpandedBeansItem() {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFF133B37),
      borderRadius: BorderRadius.circular(24),
    ),
    child: Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset('assets/images/coffe1.png', width: 85, height: 85, fit: BoxFit.cover),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Liberica Coffee Beans", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const Text("With Steamed Milk", style: TextStyle(color: Colors.white54, fontSize: 11)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFF0A2724), borderRadius: BorderRadius.circular(8)),
                    child: const Text("Medium Roasted", style: TextStyle(color: Colors.white70, fontSize: 10)),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildNewSizeRow("250gm", "\$ 4.20"),
        _buildNewSizeRow("500gm", "\$ 4.20"),
        _buildNewSizeRow("1kg", "\$ 4.20"),
      ],
    ),
  );
}


Widget _buildNewSizeRow(String size, String price) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8), // استخدمنا padding بدل العرض الثابت
          decoration: BoxDecoration(
            color: const Color(0xFF0A2724),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(size, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
        ),
        const SizedBox(width: 20),
        Text(price, style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 14)),
        const Spacer(),
        Row(
          children: [
            _buildQtyButton(Icons.remove),
           const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child:Text("1", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
           ),
            _buildQtyButton(Icons.add),
          ],
        ),
      ],
    ),
  );
}
  
  
                      
                  
           
          
   
  }

  Widget _buildQtyButton(IconData icon, {bool isMinus = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFFD4AF37),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, size: 16, color: const Color(0xFF0A2724)),
    );
  }
  
  Widget _buildBottomPaySection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF0A2724),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            
            children: [
              const Text("Total Price", style: TextStyle(color: Colors.white54, fontSize: 12)),
              const SizedBox(height: 4),
              const Text("\$ 10.40", style: TextStyle(color:Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
         InkWell(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PaymentScreen()),
    );
  },
  child: Container(
    width: 200,
    height: 48,
    decoration: BoxDecoration(
      color: const Color(0xFFD4AF37),
      borderRadius: BorderRadius.circular(16),
    ),
    child: const Center(
      child: Text("Pay", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
    ),
  ),
         ),
        ],
      ),
    );
  }
    
  
         
      
    

     
  
    