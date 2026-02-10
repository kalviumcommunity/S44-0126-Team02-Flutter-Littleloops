import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CaregiverHome extends StatelessWidget {
  const CaregiverHome({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text("Parents Looking for Care")),
      body: StreamBuilder(
  stream: FirebaseFirestore.instance
      .collection("requests")
      .where("caregiverId", isEqualTo: user!.uid)
      .snapshots(),
  builder: (context, snapshot) {
    if (!snapshot.hasData) {
      return const Center(child: CircularProgressIndicator());
    }

    if (snapshot.data!.docs.isEmpty) {
      return const Center(child: Text("No requests yet"));
    }

    return ListView(
      children: snapshot.data!.docs.map((doc) {
        return Card(
          margin: const EdgeInsets.all(12),
          child: ListTile(
            title: Text(doc["parentName"]),
            subtitle: Text("Status: ${doc["status"]}"),
            trailing: ElevatedButton(
              child: const Text("Apply"),
              onPressed: () async {
                await FirebaseFirestore.instance
                    .collection("requests")
                    .doc(doc.id)
                    .update({"status": "applied"});

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Applied successfully")),
                );
              },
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