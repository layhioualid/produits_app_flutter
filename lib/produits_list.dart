import 'dart:io';
import 'package:flutter/material.dart';
import '../model/produit.dart';
import 'add_produit.dart';
import 'produit_details.dart';

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  List<Produit> produits = [];

  void saveProduit(Produit produit) {
    setState(() {
      produits.add(produit);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des produits'),
      ),
      body: produits.isEmpty
          ? const Center(child: Text('Aucun produit ajouté.'))
          : ListView.builder(
              itemCount: produits.length,
              itemBuilder: (context, index) {
                final produit = produits[index];
                return ListTile(
                  leading: produit.photo.isNotEmpty
                      ? Image.file(File(produit.photo), width: 60, height: 60, fit: BoxFit.cover)
                      : const Icon(Icons.image_not_supported),
                  title: Text(produit.libelle),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProduitDetails(produit: produit),
                      ),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddProduitForm(onAddProduit: saveProduit),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
