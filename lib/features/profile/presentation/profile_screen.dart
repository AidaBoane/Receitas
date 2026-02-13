import 'package:flutter/material.dart';
import '../../auth/auth_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final authService = AuthService();

    try {
      await authService.signOut();
      // AuthGate automatic navegation
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Logout falhou: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final email = authService.getCurrentUserEmail() ?? 'Sem email';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 12),
          Center(
            child: Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFE8D8F3),
              ),
              child: const Icon(
                Icons.person,
                size: 70,
                color: Color(0xFF5A34C9),
              ),
            ),
          ),
          const SizedBox(height: 20),

          const Text('Nome', style: TextStyle(fontSize: 12)),
          const SizedBox(height: 6),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              hintText: 'Value',
              isDense: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
            ),
          ),

          const SizedBox(height: 14),
          const Text('Email', style: TextStyle(fontSize: 12)),
          const SizedBox(height: 6),
          TextField(
            enabled: false,
            controller: TextEditingController(text: email),
            decoration: InputDecoration(
              isDense: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
            ),
          ),

          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Editar (ainda não implementado)')),
                );
              },
              child: const Text('Editar'),
            ),
          ),

          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => _logout(context),
              child: const Text('Logout'),
            ),
          ),
        ],
      ),
    );
  }
}
