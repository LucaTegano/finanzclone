import 'package:finanz/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Account',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        children: [
          const SizedBox(height: 20),
          _buildUserCard(context),
          const SizedBox(height: 30),
          _buildSectionHeader('MENU', context),
          const SizedBox(height: 10),
          _buildMenuItem(
            context: context,
            emoji: '⚙️',
            title: 'Impostazioni',
            subtitle: 'Modifica le impostazioni',
            onTap: () {},
          ),
          _buildMenuItem(
            context: context,
            emoji: '🎨',
            title: 'Tema',
            subtitle: 'Cambia il tema dell\'app',
            onTap: () => _showThemeDialog(context, ref),
          ),
          _buildMenuItem(
            context: context,
            emoji: '💎',
            title: 'Premium',
            subtitle: 'Dettagli abbonamento',
            onTap: () {},
          ),
          _buildMenuItem(
            context: context,
            emoji: '🫶',
            title: 'Invita un amico',
            subtitle: 'Genera codice',
            onTap: () {},
          ),
          _buildMenuItem(
            context: context,
            emoji: '💖',
            title: 'I tuoi interessi',
            subtitle: 'Cambia i tuoi interessi',
            onTap: () {},
          ),
          const SizedBox(height: 30),
          _buildSectionHeader('ALTRO', context),
          const SizedBox(height: 10),
          _buildMenuItem(
            context: context,
            emoji: '🔎',
            title: 'Utilizza codice',
            subtitle: 'Inserisci il codice',
            onTap: () {},
          ),
          _buildMenuItem(
            context: context,
            emoji: '✨',
            title: 'Valuta app',
            subtitle: 'Lascia una recensione',
            onTap: () {},
          ),
          _buildMenuItem(
            context: context,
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

  void _showThemeDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
            title: Text(
            'Seleziona Tema',
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
            ),
            ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<ThemeMode>(
                title: const Text('Chiaro'),
                value: ThemeMode.light,
                groupValue: ref.watch(themeNotifierProvider),
                onChanged: (value) {
                  ref.read(themeNotifierProvider.notifier).setTheme(value!);
                  Navigator.of(context).pop();
                },
              ),
              RadioListTile<ThemeMode>(
                title: const Text('Scuro'),
                value: ThemeMode.dark,
                groupValue: ref.watch(themeNotifierProvider),
                onChanged: (value) {
                  ref.read(themeNotifierProvider.notifier).setTheme(value!);
                  Navigator.of(context).pop();
                },
              ),
              RadioListTile<ThemeMode>(
                title: const Text('Sistema'),
                value: ThemeMode.system,
                groupValue: ref.watch(themeNotifierProvider),
                onChanged: (value) {
                  ref.read(themeNotifierProvider.notifier).setTheme(value!);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.6),
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildUserCard(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
          child: const Text('🤓', style: TextStyle(fontSize: 30)),
        ),
        title: const Text('Luca', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('lucategano999@gmail.com'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required String emoji,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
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
