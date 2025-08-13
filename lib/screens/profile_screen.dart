import 'package:flutter/material.dart';

import '../theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ✅ Pehle "Profile" text
          const Center(
            child: Text(
              "Profile",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // ✅ Profile photo with edit icon
          Center(
            child: Stack(
              children: [
                const CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage("assets/images/pratik's photo.jpg"),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor: kPrimaryGreen,
                    child: const Icon(Icons.edit, size: 14, color: Colors.white),
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 12),
          const Center(
            child: Text(
              "Terry Melton",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),

          _infoCard("Personal info", [
            _infoRow(Icons.person, "Name", "Terry Melton"),
            _infoRow(Icons.email, "E-mail", "melton89@gmail.com"),
            _infoRow(Icons.phone, "Phone number", "+1 201 555-0123"),
            _infoRow(Icons.home, "Home address",
                "70 Rainey Street, Apartment 146, Austin TX 78701"),
          ]),
          const SizedBox(height: 20),
          _infoCard("Account info", [
            _infoRow(Icons.credit_card, "Account Number", "**** **** **** 4568"),
          ]),
        ],
      ),
    );
  }

  static Widget _infoCard(String title, List<Widget> children) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                if (title == "Personal info")
                  const Text(
                    "Edit",
                    style: TextStyle(
                        fontSize: 14, color: Colors.blue),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }

  static Widget _infoRow(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: kTextDark),
      title: Text(label),
      subtitle: Text(value, style: const TextStyle(color: kTextLight)),
    );
  }
}
