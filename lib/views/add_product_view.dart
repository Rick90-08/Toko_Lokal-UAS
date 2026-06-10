import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../viewmodels/product_viewmodel.dart';

class AddProductView extends StatelessWidget {
  AddProductView({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController imageController = TextEditingController(); // Pake link gambar dari Google/Unsplash

  @override
  Widget build(BuildContext context) {
    final productViewModel = Provider.of<ProductViewModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Produk Baru'), backgroundColor: Colors.teal),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Nama Produk', border: OutlineInputBorder())),
            const SizedBox(height: 15),
            TextField(controller: priceController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Harga (Angka saja)', border: OutlineInputBorder())),
            const SizedBox(height: 15),
            TextField(controller: descController, maxLines: 3, decoration: const InputDecoration(labelText: 'Deskripsi', border: OutlineInputBorder())),
            const SizedBox(height: 15),
            TextField(controller: imageController, decoration: const InputDecoration(labelText: 'Link Gambar (URL)', border: OutlineInputBorder())),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                onPressed: () async {
                  // Validasi sederhana
                  if (nameController.text.isNotEmpty && priceController.text.isNotEmpty) {
                    Product newProduct = Product(
                      name: nameController.text,
                      price: int.parse(priceController.text),
                      description: descController.text,
                      imageUrl: imageController.text.isNotEmpty ? imageController.text : 'https://via.placeholder.com/150', // Gambar default jika kosong
                    );
                    
                    await productViewModel.addProduct(newProduct);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Produk berhasil ditambahkan!')));
                    Navigator.pop(context); // Kembali ke Home
                  }
                },
                child: const Text('Simpan Produk', style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}