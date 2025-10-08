import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Account',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        children: [
          const SizedBox(height: 20),
          _buildUserCard(),
          const SizedBox(height: 30),
          _buildSectionHeader('MENU'),
          const SizedBox(height: 10),
          _buildMenuItem(
            emoji: '⚙️',
            title: 'Impostazioni',
            subtitle: 'Modifica le impostazioni',
            onTap: () {},
          ),
          _buildMenuItem(
            emoji: '💎',
            title: 'Premium',
            subtitle: 'Dettagli abbonamento',
            onTap: () {},
          ),
          _buildMenuItem(
            emoji: '🫶',
            title: 'Invita un amico',
            subtitle: 'Genera codice',
            onTap: () {},
          ),
          _buildMenuItem(
            emoji: '💖',
            title: 'I tuoi interessi',
            subtitle: 'Cambia i tuoi interessi',
            onTap: () {},
          ),
          const SizedBox(height: 30),
          _buildSectionHeader('ALTRO'),
          const SizedBox(height: 10),
          _buildMenuItem(
            emoji: '🔎',
            title: 'Utilizza codice',
            subtitle: 'Inserisci il codice',
            onTap: () {},
          ),
          _buildMenuItem(
            emoji: '✨',
            title: 'Valuta app',
            subtitle: 'Lascia una recensione',
            onTap: () {},
          ),
          _buildMenuItem(
            emoji: '🧑‍💻',
            title: 'Supporto',
            subtitle: 'Contatta il supporto',
            onTap: () {},
          ),
          const SizedBox(height: 20),
          Center(
            child: TextButton(
              onPressed: () {
                // Logout logic here
              },
              child: const Text(
                'Logout',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.grey.shade600,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildUserCard() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 0,
      color: Colors.grey.shade100,
      child: const ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: Color(0xFFE0E0E0),
          child: Text('🤓', style: TextStyle(fontSize: 30)),
        ),
        title: Text('Luca', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('lucategano999@gmail.com'),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }

  Widget _buildMenuItem({
    required String emoji,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 0,
      color: Colors.grey.shade100,
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Text(emoji, style: const TextStyle(fontSize: 24)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
