import 'package:flutter/material.dart';

class ClientsPage extends StatelessWidget {
  const ClientsPage({super.key});

  final List<Map<String, String>> clients = const [
    {"name": "Alioune Badara Diouf", "email": "alioud@mail.com", "city": "Casablanca"},
    {"name": "Thierno Niang", "email": "seugnthier@mail.com", "city": "Ifrane"},
    {"name": "Mansour Seck", "email": "boromdaradji@mail.com", "city": "Marakech"},
    {"name": "Anta Seck", "email": "antaseck@mail.com", "city": "Agadir"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.separated(
        padding: const EdgeInsets.all(8),
        itemCount: clients.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final client = clients[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.indigo.shade100,
              child: Text(client['name']![0]), // Première lettre
            ),
            title: Text(client['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("${client['email']} • ${client['city']}"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(client['name']!),
                  content: Text("Email: ${client['email']}\nVille: ${client['city']}"),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text("Fermer"))
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.person_add),
      ),
    );
  }
}