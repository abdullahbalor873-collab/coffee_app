import 'package:flutter/material.dart';

class BeanDetailsScreen extends StatefulWidget {
  final Map<String, String> item;

  const BeanDetailsScreen({Key? key, required this.item}) : super(key: key);

  @override
  State<BeanDetailsScreen> createState() => _BeanDetailsScreenState();
}

class _BeanDetailsScreenState extends State<BeanDetailsScreen> {
  String selectedSize = "250gm";
  bool _isFavorite = false;

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A2724), 
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
         
            Stack(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height * 0.6,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                    image: DecorationImage(
                      image: AssetImage(widget.item["image"]!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
           
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                       IconButton(
                      icon: Icon(
                     _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite ? Colors.red : Colors.white,    
                     ),
                     onPressed: () {
                     setState(() {
                    _isFavorite = !_isFavorite;  
    });
  },
),
                      ],
                    ),
                  ),
                ),
               
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.item["name"] ?? "Robusta Beans",
                              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                            ),
                            const Text(
                              "From Africa",
                              style: TextStyle(color: Colors.white, fontSize: 12),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Color(0xFFE6B941), size: 18),
                                const SizedBox(width: 4),
                                const Text("4.5", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                Text(" (6,879)", style: TextStyle(color: Colors.white, fontSize: 12)),
                                ],
                            ),
                          ],
                        ),
                  
                        Column(
                          children: [
                            Row(
                              children: [
                                _buildBadgeIcon(Icons.coffee, "Bean"),
                                const SizedBox(width: 10),
                                _buildBadgeIcon(Icons.location_on, "Africa"),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF163E3A),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text("Medium Roasted", style: TextStyle(color: Colors.white, fontSize: 10)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

        
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Description", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text(
                    "Arabica beans are by far the most popular type of coffee beans, making up about 60% of the world's coffee. These tasty beans originated many centuries ago in the highlands of Ethiopia, and may even be the first coffee beans ever consumed!",
                    style: TextStyle(color: Colors.white, fontSize: 12, height: 1.5,fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  const Text("Size", style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  
            
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSizeButton("250gm"),
                      _buildSizeButton("500gm"),
                      _buildSizeButton("1000gm"),
                    ],
                  ),
                  const SizedBox(height: 30),

                
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Price", style: TextStyle(color: Colors.white, fontSize: 12)),
                          Text(
                            "\$10.50",
                           style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD4AF37),
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: () {},
                        child: const Text("Add to Cart", style: TextStyle(color: Color(0xFF0A2724), fontSize: 16, fontWeight: FontWeight.bold)),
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


  Widget _buildBadgeIcon(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF163E3A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFFD4AF37), size: 20),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
        ],
      ),
    );
  }


  Widget _buildSizeButton(String size) {
    bool isSelected = selectedSize == size;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedSize = size;
        });
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.26,
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0A2724) : const Color(0xFF163E3A),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? const Color(0xFFD4AF37) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Text(
          size,
          style: TextStyle(
            color: isSelected ? const Color(0xFFD4AF37) : Colors.white60,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}