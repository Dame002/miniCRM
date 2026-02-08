import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'clients_page.dart';
import 'orders_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const DashboardPage(),
    const ClientsPage(),
    const OrdersPage(),
  ];

  void _onStepTo(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mini CRM")),
      drawer: Drawer(
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("Dame SECK"),
              accountEmail: Text("dameseck207@gmail.com"),
              currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text("Dashboard"),
              selected: _currentIndex == 0,
              onTap: () { _onStepTo(0); Navigator.pop(context); },
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text("Clients"),
              selected: _currentIndex == 1,
              onTap: () { _onStepTo(1); Navigator.pop(context); },
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text("Commandes"),
              selected: _currentIndex == 2,
              onTap: () { _onStepTo(2); Navigator.pop(context); },
            ),

            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"), iconColor: Colors.red,
              onTap: () {
              
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Déconnexion"),
                    content: const Text("Êtes-vous sûr de vouloir vous déconnecter ?"),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text("Annuler")),
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text("Déconnecter")),
                    ],
                  ),
                );
              },
            ),

        
          ],
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onStepTo,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard', ),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Clients'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Commandes'),
          
        ],
      ),
    );
  }
}