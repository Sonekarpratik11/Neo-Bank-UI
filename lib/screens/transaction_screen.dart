import 'package:flutter/material.dart';

class TranscationScreen extends StatelessWidget {
  const TranscationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== TOP BAR =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Add money",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            // ===== SELECT CARD =====
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Select card",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 200, // Card height
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: [
                  const SizedBox(width: 5),
                  _cardImage("assets/images/green card.png"),
                  const SizedBox(width: 5),
                  _cardImage("assets/images/card_black.png"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ===== ADD MONEY SECTION =====
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Add money to Neobank",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 12),

            _optionTile("Move your direct deposit", Icons.attach_money),
            _optionTile("Transfer from other banks", Icons.swap_horiz),
            _optionTile("Apple Pay", Icons.phone_iphone),
            _optionTile("Debit / Credit Card", Icons.credit_card),
          ],
        ),
      ),
    );
  }

  // ===== CARD IMAGE WIDGET =====
  static Widget _cardImage(String assetPath) {
    return AspectRatio(
      aspectRatio: 1.6, // standard debit/credit card ratio
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          assetPath,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // ===== OPTION TILE WIDGET =====
  static Widget _optionTile(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          leading: Icon(icon, color: Colors.black87),
          title: Text(title, style: const TextStyle(fontSize: 14)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 14),
          onTap: () {},
        ),
      ),
    );
  }
}