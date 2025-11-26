import 'package:flutter/material.dart';
import 'models/produit.dart';
import 'page_detail_produit';

class ListProduits extends StatelessWidget {
  ListProduits({super.key});

  final List<Produit> produits = [
    Produit(
      nom: "Ordinateur Portable",
      description: "Laptop puissant pour travail et gaming.",
      prix: 1200.0,
    ),
    Produit(
      nom: "Smartphone",
      description: "telephone nouvelle generation avec triple caméra .",
      prix: 900.0,
    ),
    Produit(
      nom: "Casque bleutooth",
      description: "Casque sans fil avec reduction de bruit .",
      prix: 150.0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Liste des Produits")),
      body: ListView.builder(
        itemCount: produits.length,
        itemBuilder: (context, index) {
          final produit = produits[index];
          return Card(
            child: ListTile(
              title: Text(produit.nom),
              subtitle: Text("${produit.prix} \$"),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailsProduit(produit: produit),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
