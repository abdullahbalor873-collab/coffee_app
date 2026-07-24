import 'package:flutter/material.dart';

class OrderScreens extends StatelessWidget {
  const OrderScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A2724), 
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white54, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Order History',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFD4AF37), width: 1.5), // لون حدود بروفايل ذهبي مطابق
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/images/per.png',
                  width: 33,
                  height: 33,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 20, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTabItem('All', isSelected: true),
                _buildTabItem('Delivery', isSelected: false),
                _buildTabItem('In-House', isSelected: false),
                _buildTabItem('Canceled', isSelected: false),
              ],
            ),
          ),
          
         
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                const SizedBox(height: 10),
                _buildOrderCard(
                  date: '20th March 2023',
                  totalAmount: '\$ 74.40',
                  items: [
                    _OrderItemData(
                      title: 'Cappuccino',
                      subtitle: 'With steamed milk',
                      price: '\$ 37.20',
                      imagePath: 'assets/images/co2.png',
                      sizes: [
                        _SizeDetail('S', '\$ 4.20', 'x 2', '8.40'),
                        _SizeDetail('M', '\$ 6.20', 'x 2', '12.40'),
                        _SizeDetail('L', '\$ 8.20', 'x 2', '16.40'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
              
                _buildOrderCard(
                  date: '19th March 2023',
                  totalAmount: '\$ 74.40',
                  items: [
                    _OrderItemData(
                      title: 'Liberica Beans',
                      subtitle: 'From Africa',
                      price: '\$ 37.20',
                      imagePath: 'assets/images/coffe1.png', 
                      sizes: [
                        _SizeDetail('250gm', '\$ 4.20', 'x 2', '8.40'),
                        _SizeDetail('500gm', '\$ 6.20', 'x 2', '12.40'),
                        _SizeDetail('1kg', '\$ 8.20', 'x 2', '16.40'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEBC114), 
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () {},
                child: const Text(
                  'Download',
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildTabItem(String title, {required bool isSelected}) {
    return Text(
      title,
      style: TextStyle(
        color: isSelected ? const Color(0xFFD4AF37) : Colors.white60,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        fontSize: 14,
        decoration: TextDecoration.none,
      ),
    );
  }

  
  Widget _buildOrderCard({required String date, required String totalAmount, required List<_OrderItemData> items}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2522),   
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
         
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Order Date', style: TextStyle(color: Colors.white60, fontSize: 10)),
                  const SizedBox(height: 4),
                  Text(date, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('Total Amount', style: TextStyle(color: Colors.white60, fontSize: 10)),
                  const SizedBox(height: 4),
                  Text(totalAmount, style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 13, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: Colors.white12, height: 1),
          ),
        
          ...items.map((item) => Column(
            children: [
              Row(
                children: [
                  
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: const Color(0xFF222C29),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        item.imagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.coffee, color: Color(0xFFD4AF37), size: 22),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                        const SizedBox(height: 2),
                        Text(item.subtitle, style: const TextStyle(color: Colors.white60, fontSize: 11)),
                      ],
                    ),
                  ),
                  Text(item.price, style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 15)),
                ],
              ),
              const SizedBox(height: 14),
              
              ...item.sizes.map((size) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.5, horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(size.sizeName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                    Text(size.unitPrice, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                    Text(size.quantity, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                    Text(size.totalPrice, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                  ],
                ),
              )),
            ],
          )),
        ],
      ),
    );
  }
}


class _OrderItemData {
  final String title;
  final String subtitle;
  final String price;
  final String imagePath;
  final List<_SizeDetail> sizes;

  _OrderItemData({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.imagePath,
    required this.sizes,
  });
}

class _SizeDetail {
  final String sizeName;
  final String unitPrice;
  final String quantity;
  final String totalPrice;

  _SizeDetail(this.sizeName, this.unitPrice, this.quantity, this.totalPrice);
}