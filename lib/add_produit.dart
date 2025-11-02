import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../model/produit.dart';

class AddProduitForm extends StatefulWidget {
  final Function(Produit) onAddProduit;

  const AddProduitForm({super.key, required this.onAddProduit});

  @override
  State<AddProduitForm> createState() => _AddProduitFormState();
}

class _AddProduitFormState extends State<AddProduitForm> {
  final _formKey = GlobalKey<FormState>();
  final Produit _produit = Produit(libelle: '', description: '', prix: 0.0, photo: '');
  String _pickedImagePath = '';

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedImage = await picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      setState(() {
        _pickedImagePath = pickedImage.path;
        _produit.photo = pickedImage.path;
      });
    }
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      widget.onAddProduit(_produit);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un produit')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Libellé'),
                  validator: (value) => value!.isEmpty ? 'Entrez le libellé' : null,
                  onSaved: (value) => _produit.libelle = value!,
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Description'),
                  validator: (value) => value!.isEmpty ? 'Entrez la description' : null,
                  onSaved: (value) => _produit.description = value!,
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Prix'),
                  keyboardType: TextInputType.number,
                  validator: (value) => value!.isEmpty ? 'Entrez le prix' : null,
                  onSaved: (value) => _produit.prix = double.parse(value!),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Column(
                    children: [
                      _pickedImagePath.isEmpty
                          ? const Icon(Icons.image, size: 100)
                          : Image.file(File(_pickedImagePath), height: 150),
                      ElevatedButton.icon(
                        onPressed: _pickImage,
                        icon: const Icon(Icons.photo),
                        label: const Text("Choisir une image"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: _saveForm,
                    child: const Text('Ajouter le produit'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
