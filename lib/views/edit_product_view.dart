import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../viewmodels/product_viewmodel.dart';

class EditProductView extends StatefulWidget {
  final Product product; // Menerima data produk yang mau diedit

  const EditProductView({super.key, required this.product});

  @override
  State<EditProductView> createState() => _EditProductViewState();
}

class _EditProductViewState extends State<EditProductView> {
  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController descController;
  late TextEditingController imageController;

  @override
  void initState() {
    super.initState();
    // Mengisi kolom otomatis dengan data produk lama
    nameController = TextEditingController(text: widget.product.name);
    priceController = TextEditingController(text: widget.product.price.toString());
    descController = TextEditingController(text: widget.product.description);
    imageController = TextEditingController(text: widget.product.imageUrl);
  }

  @override
  Widget build(BuildContext context) {
    final productViewModel = Provider.of<ProductViewModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Produk'), backgroundColor: Colors.teal),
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
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), // Warna orange sebagai penanda edit
                onPressed: () async {
                  if (nameController.text.isNotEmpty && priceController.text.isNotEmpty) {
                    // Buat objek produk baru untuk menimpa yang lama
                    Product updatedProduct = Product(
                      name: nameController.text,
                      price: int.parse(priceController.text),
                      description: descController.text,
                      imageUrl: imageController.text.isNotEmpty ? imageController.text : 'https://via.placeholder.com/150',
                    );
                    
                    // Panggil fungsi Update, dan lempar ID produk yang lama
                    await productViewModel.updateProduct(widget.product.id!, updatedProduct);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Produk berhasil diperbarui!')));
                    Navigator.pop(context); // Kembali ke Home
                  }
                },
                child: const Text('Simpan Perubahan', style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}