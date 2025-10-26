import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black87,
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _navItem(context, '/', Icons.home, 'Beranda'),
          _navItem(context, '/tentang', Icons.person, 'Tentang'),
          _navItem(context, '/layanan', Icons.laptop, 'Keahlian'),
          _navItem(context, '/kontak', Icons.email, 'Kontak'),
        ],
      ),
    );
  }

  Widget _navItem(BuildContext context, String route, IconData icon, String label) {
    return GestureDetector(
      onTap: () {
        if (ModalRoute.of(context)?.settings.name != route) {
          Navigator.pushNamed(context, route);
        }
      },
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 16)),
        ],
      ),
    );
  }
}
