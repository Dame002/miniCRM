import 'package:flutter/material.dart';
import '../widgets/kpi_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Tableau de bord", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const Text("Bienvenue Mr.SECK dans votre dashboard", style: TextStyle(fontSize: 16, color: Colors.grey)),
          const SizedBox(height: 20),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: const [
              KPICard(title: "Clients", value: "150", icon: Icons.group, color: Colors.blue),
              KPICard(title: "Commandes", value: "42", icon: Icons.list_alt, color: Colors.orange),
              KPICard(title: "Revenu", value: "15 000 DH", icon: Icons.money, color: Colors.green),
            ],
          )
        ],
      ),
    );
  }
}