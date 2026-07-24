import 'package:flutter/material.dart';

class CobonScreen extends StatelessWidget {
  const CobonScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A2724), 
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Text(
                "Best Coffee For You",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

      
              _buildUserPointsCard(),
              const SizedBox(height: 25),

          
              Row(
                children: const [
                  Icon(Icons.local_offer, color: Colors.white70, size: 20),
                  SizedBox(width: 8),
                  Text(
                    "Cubons",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),

          
              _buildCouponCard(
                title: "70% discount for any instant\ncoffee package",
                badgeText: "70%",
                hasMoreInfo: true,
              ),
              _buildCouponCard(
                title: "new special Americano",
                badgeText: "%",
                hasMoreInfo: true,
              ),
              _buildCouponCard(
                title: "30% discount for any coffee\npackage",
                badgeText: "%",
                hasMoreInfo: false,
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildUserPointsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF35524A), // لون الـ Containers المعتمد عندك
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFE6CCA0).withOpacity(0.4),
          width: 1.5,
        
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Colors.white.withOpacity(0.2),
                child: const Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Mustafa Hussein",
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "+9564454522",
                    style: TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
        
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    const Text(
      "My Total Beans",
      style: TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    ),
    Row(
      children: const [
        Text(
          "256",
          style: TextStyle(
            color: Color(0xFFE6CCA0),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(width: 4),
        Icon(Icons.eco, color: Color(0xFFE6CCA0), size: 18),
      ],
    ),
  ],
),
const SizedBox(height: 8),


Container(
  width: double.infinity,
  padding: const EdgeInsets.only(bottom: 4), 
  decoration: BoxDecoration(
    border: Border(
      bottom: BorderSide(
        color: const Color(0xFFE6CCA0).withOpacity(0.4),
        width: 1,
      ),
    ),
  ),
 child:  Center(
  child:  Text(
    "Collect more beans to unlock coupons",
    style: TextStyle(
      color: Color(0xFFE6CCA0), 
      fontSize: 13,
      fontWeight: FontWeight.w400,
  
    decorationColor:  Color(0xFFE6CCA0).withOpacity(0.4),
    decorationThickness: 1,

  
    ),
  ),
),
),
          const SizedBox(height: 15),
         
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFE6CCA0), 
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.qr_code, color: Color(0xFF0A2724), size: 18),
                SizedBox(width: 8),
                Text(
                  "Scan me",
                  style: TextStyle(color: Color(0xFF0A2724), fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildCouponCard({required String title, required String badgeText, required bool hasMoreInfo}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1D3530),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.08),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, height: 1.4),
                ),
                if (hasMoreInfo) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6CCA0).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "more info >>",
                      style: TextStyle(color: Color(0xFFE6CCA0), fontSize: 11),
                    ),
                  ),
                ]
              ],
            ),
          ),
          
          Stack(
            alignment: Alignment.center,
            children: [
              Icon(Icons.confirmation_number, color: const Color(0xFFE6CCA0).withOpacity(0.3), size: 45),
              Text(
                badgeText,
                style: const TextStyle(color: Color(0xFFE6CCA0), fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}