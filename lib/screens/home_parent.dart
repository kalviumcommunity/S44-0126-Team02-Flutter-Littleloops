import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ParentHome extends StatelessWidget {
  const ParentHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Available Caregivers")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("users")
            .where("role", isEqualTo: "Nanny")
            .snapshots(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No caregivers yet"));
          }

          return ListView(
            children: snapshot.data!.docs.map((doc) {

              final data = doc.data() as Map<String, dynamic>;

              final name = data["name"] ?? "No name";
              final experience = data["experience"] ?? "0";
              final rating = data["rating"] ?? "New";
              final verified = data["verified"] ?? false;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(name),
                  subtitle: Text(
                    "Experience: $experience years | Rating: $rating",
                  ),
                  trailing: Text(
                    verified ? "Verified" : "Pending",
                    style: TextStyle(
                      color: verified ? Colors.green : Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
