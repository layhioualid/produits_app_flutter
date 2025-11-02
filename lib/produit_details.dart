import 'dart:io';
import 'package:flutter/material.dart';
import '../model/produit.dart';

class ProduitDetails extends StatelessWidget {
  final Produit produit;

  const ProduitDetails({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(produit.libelle)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            produit.photo.isNotEmpty
                ? Image.file(File(produit.photo), height: 200)
                : const Icon(Icons.image_not_supported, size: 150),
            const SizedBox(height: 20),
            Text(
              produit.libelle,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(produit.description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text(
              'Prix : ${produit.prix.toStringAsFixed(2)} DH',
              style: const TextStyle(fontSize: 18, color: Colors.blueAccent),
            ),
          ],
        ),
      ),
    );
  }
}
