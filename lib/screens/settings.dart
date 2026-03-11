import 'package:flutter/material.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // User Profile Picture
              Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(
                    'https://via.placeholder.com/150', // Replace with user's profile picture URL
                  ),
                  backgroundColor: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 20),

              // User Name
              const Text(
                "John Doe", // Replace with user's name
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),

              // User Email
              const Text(
                "johndoe@example.com", // Replace with user's email
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 30),

              // User Details Section
              Expanded(
                child: ListView(
                  children: [
                    ListTile(
                      leading: const Icon(
                        Icons.person,
                        color: Colors.blueAccent,
                      ),
                      title: const Text(
                        "Account",
                        style: TextStyle(color: Colors.white),
                      ),
                      onTap: () {
                        // Navigate to account settings
                      },
                    ),
                    const Divider(color: Colors.grey),

                    ListTile(
                      leading: const Icon(
                        Icons.lock,
                        color: Colors.orangeAccent,
                      ),
                      title: const Text(
                        "Privacy",
                        style: TextStyle(color: Colors.white),
                      ),
                      onTap: () {
                        // Navigate to privacy settings
                      },
                    ),
                    const Divider(color: Colors.grey),

                    ListTile(
                      leading: const Icon(
                        Icons.notifications,
                        color: Colors.greenAccent,
                      ),
                      title: const Text(
                        "Notifications",
                        style: TextStyle(color: Colors.white),
                      ),
                      onTap: () {
                        // Navigate to notification settings
                      },
                    ),
                    const Divider(color: Colors.grey),

                    ListTile(
                      leading: const Icon(Icons.help, color: Colors.redAccent),
                      title: const Text(
                        "Help & Support",
                        style: TextStyle(color: Colors.white),
                      ),
                      onTap: () {
                        // Navigate to help and support
                      },
                    ),
                    const Divider(color: Colors.grey),

                    ListTile(
                      leading: const Icon(
                        Icons.logout,
                        color: Colors.purpleAccent,
                      ),
                      title: const Text(
                        "Logout",
                        style: TextStyle(color: Colors.white),
                      ),
                      onTap: () {
                        // Handle logout
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
