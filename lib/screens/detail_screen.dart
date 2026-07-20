import 'dart:io';
import 'package:flutter/material.dart';
import '../models/product.dart';
import 'edit_product_screen.dart';
import '../db/database_helper.dart';
import 'map_screen.dart';

class DetailScreen extends StatelessWidget {
  final Product product;

  const DetailScreen({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final imageExists =
        product.imagePath.isNotEmpty &&
        File(product.imagePath).existsSync();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F1),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF8F6F1),
        iconTheme: const IconThemeData(
          color: Colors.black87,
        ),
      ),

      body:
      SingleChildScrollView(
  padding: const EdgeInsets.all(18),
  child: Column(
    children: [

      // BOTÓN AGREGAR (solo decorativo como en el mockup)
      Align(
        alignment: Alignment.centerLeft,
        child: CircleAvatar(
          radius: 30,
          backgroundColor: const Color(0xFF5E6F3A),
          child: const Icon(
            Icons.add,
            color: Colors.white,
            size: 35,
          ),
        ),
      ),

      const SizedBox(height: 25),

      // TARJETA DEL PRODUCTO
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0,4),
            ),
          ],
        ),

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: imageExists
                  ? Image.file(
                      File(product.imagePath),
                      width: 110,
                      height: 110,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: 110,
                      height: 110,
                      color: Colors.grey.shade300,
                      child: const Icon(
                        Icons.image,
                        size: 40,
                      ),
                    ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [

                      Text(
                        product.name,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "${product.id}",
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Cantidad: ${product.quantity}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    product.description,
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.black54,
                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),

      const SizedBox(height: 25),
      // TARJETA VER EN MAPA
Container(
  margin: const EdgeInsets.only(bottom: 18),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 6,
        offset: Offset(0, 3),
      ),
    ],
  ),
  child: ListTile(
    leading: const Icon(
      Icons.map_outlined,
      color: Colors.black87,
      size: 30,
    ),
    title: const Text(
      "Ver en mapa",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    trailing: const Icon(
      Icons.location_on,
      color: Colors.redAccent,
      size: 32,
    ),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MapScreen(product: product),
        ),
      );
    },
  ),
),

// TARJETA EDITAR PRODUCTO
Container(
  margin: const EdgeInsets.only(bottom: 18),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 6,
        offset: Offset(0, 3),
      ),
    ],
  ),
  child: ListTile(
    leading: const Icon(
      Icons.edit,
      color: Colors.black87,
    ),
    title: const Text(
      "Editar producto",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    trailing: const Icon(Icons.chevron_right),
    onTap: () async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => EditProductScreen(product: product),
        ),
      );

      Navigator.pop(context);
    },
  ),
),

// TARJETA ELIMINAR PRODUCTO
Container(
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 6,
        offset: Offset(0, 3),
      ),
    ],
  ),
  child: ListTile(
    leading: const Icon(
      Icons.delete,
      color: Colors.redAccent,
    ),
    title: const Text(
      "Eliminar producto",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    trailing: const Icon(Icons.chevron_right),
    onTap: () async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: const Center(
        child: Text(
          "Confirmar eliminación",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      content: Text(
        "¿Deseas eliminar el producto \"${product.name}\"?",
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 17),
      ),
      actionsAlignment: MainAxisAlignment.spaceEvenly,
      actions: [

        OutlinedButton(
          style: OutlinedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            Navigator.pop(context, false);
          },
          child: const Text("Cancelar"),
        ),

        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            Navigator.pop(context, true);
          },
          child: const Text(
            "Eliminar",
            style: TextStyle(color: Colors.white),
          ),
        ),

      ],
    ),
  );

  if (confirm == true) {
    await DatabaseHelper.instance.deleteProduct(product.id!);

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Color(0xFF5E6F3A),
        content: Text(
          "Producto eliminado correctamente",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
},
),
),

const SizedBox(height: 30),

],
),
),
);
}
}