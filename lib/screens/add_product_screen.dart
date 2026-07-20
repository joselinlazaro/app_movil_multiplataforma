import 'dart:io';
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../db/database_helper.dart';
import '../services/camera_service.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final nameCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();

  String? imagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F1),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F6F1),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          "Agregar producto",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),

      body:
      SingleChildScrollView(
  padding: const EdgeInsets.all(20),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      const SizedBox(height: 10),

      // FOTO DEL PRODUCTO
      Center(
        child: GestureDetector(
          onTap: () async {
            final path = await CameraService().takePhoto();

            if (path != null) {
              setState(() {
                imagePath = path;
              });
            }
          },
          child: Container(
            width: double.infinity,
            height: 170,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.grey.shade300,
                width: 1.5,
              ),
            ),
            child: imagePath == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [

                      Icon(
                        Icons.cloud_upload_outlined,
                        size: 60,
                        color: Colors.grey,
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Tomar foto",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.file(
                      File(imagePath!),
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
          ),
        ),
      ),

      const SizedBox(height: 30),
      // FORMULARIO
Container(
  padding: const EdgeInsets.all(18),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
  ),
  child: Column(
    children: [

      // NOMBRE
      TextField(
        controller: nameCtrl,
        decoration: InputDecoration(
          hintText: "Nombre",
          prefixIcon: const Icon(
            Icons.inventory_2_outlined,
            color: Color(0xFF5E6F3A),
          ),
          filled: true,
          fillColor: const Color(0xFFF8F8F8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),

      const SizedBox(height: 18),

      // DESCRIPCIÓN
      TextField(
        controller: descCtrl,
        maxLines: 2,
        decoration: InputDecoration(
          hintText: "Descripción",
          prefixIcon: const Icon(
            Icons.description_outlined,
            color: Color(0xFF5E6F3A),
          ),
          filled: true,
          fillColor: const Color(0xFFF8F8F8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),

      const SizedBox(height: 18),

      // CANTIDAD
      TextField(
        controller: qtyCtrl,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: "Cantidad",
          prefixIcon: const Icon(
            Icons.numbers,
            color: Color(0xFF5E6F3A),
          ),
          filled: true,
          fillColor: const Color(0xFFF8F8F8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    ],
  ),
),

const SizedBox(height: 30),
// BOTÓN GUARDAR
SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF5E6F3A),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),
    onPressed: () async {
      if (imagePath == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Debes tomar una foto"),
          ),
        );
        return;
      }

      final product = Product(
        name: nameCtrl.text,
        description: descCtrl.text,
        quantity: int.parse(qtyCtrl.text),
        imagePath: imagePath!,
        latitude: 0.0,
        longitude: 0.0,
      );

      await DatabaseHelper.instance.insertProduct(product);

      Navigator.pop(context);
    },
    child: const Text(
      "Guardar producto",
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),

const SizedBox(height: 20),

],
),
),
);
}
}