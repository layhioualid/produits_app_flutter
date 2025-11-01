import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ProduitBox extends StatelessWidget {
  final String nomProduit;
  final bool selProduit;
  final Function(bool?)? onChanged;
  final Function()? delProduit;

  const ProduitBox({
    super.key,
    required this.nomProduit,
    required this.selProduit,
    this.onChanged,
    this.delProduit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Slidable(
        endActionPane: ActionPane(
          motion: const DrawerMotion(),
          children: [
            SlidableAction(
              onPressed: (context) => delProduit?.call(),
              icon: Icons.delete,
              label: 'Supprimer',
              backgroundColor: Colors.red,
            ),
          ],
        ),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Checkbox(value: selProduit, onChanged: onChanged),
                  Text(nomProduit, style: const TextStyle(fontSize: 18)),
                ],
              ),
              const Icon(Icons.shopping_bag_outlined, color: Colors.blue),
            ],
          ),
        ),
      ),
    );
  }
}
