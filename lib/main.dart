import 'package:flutter/material.dart';
import 'listProduit.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'attelier produits ', home: ListProduits());
  }
}
