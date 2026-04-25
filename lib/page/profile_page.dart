import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // FOTO PROFILE
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage(
                "assets/image/jo.jpeg", // bisa ganti dengan foto sendiri
              ),
            ),

            const SizedBox(height: 20),

            // NAMA
            const Text(
              "Muhammad Ibraham",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            // PEKERJAAN
            const Text(
              "Fullstack Developer",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            // DESKRIPSI
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Saya adalah seorang Fullstack Developer yang memiliki minat dalam pengembangan aplikasi web dan mobile. Berpengalaman menggunakan berbagai teknologi seperti Flutter, React, dan PHP untuk membangun aplikasi yang efisien dan user-friendly.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
            ),

            const SizedBox(height: 30),

            // CARD INFO
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 4,
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.email),
                      title: Text("Email"),
                      subtitle: Text("ibramjo354@gmail.com"),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.phone),
                      title: Text("Phone"),
                      subtitle: Text("0895610828852"),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.location_on),
                      title: Text("Location"),
                      subtitle: Text("Tangerang Selatan, Pamulang Barat"),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}