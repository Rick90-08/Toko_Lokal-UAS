import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../viewmodels/product_viewmodel.dart';
import 'add_product_view.dart';
import 'edit_product_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductViewModel>(context, listen: false).fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context);
    final productViewModel = Provider.of<ProductViewModel>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Lapak JKT', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.teal,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.logout, color: Colors.white), onPressed: () => authViewModel.signOut(), tooltip: 'Keluar')
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Khas Jakarta
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Halo, Juragan!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 5),
                Text('Kelola barang dagangan lokalmu hari ini.', style: TextStyle(fontSize: 14, color: Colors.teal[100])),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // List Produk
          Expanded(
            child: productViewModel.products.isEmpty
                ? const Center(child: Text('Lapak masih kosong nih, Bang.\nTambah barang dulu yak!', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 16)))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: productViewModel.products.length,
                    itemBuilder: (context, index) {
                      var product = productViewModel.products[index];
                      return Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        margin: const EdgeInsets.only(bottom: 15),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(product.imageUrl, width: 80, height: 80, fit: BoxFit.cover),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(product.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 5),
                                    Text('Rp ${product.price}', style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold, fontSize: 14)),
                                  ],
                                ),
                              ),
                              // Tombol Aksi
                              Column(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit_square, color: Colors.orange),
                                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => EditProductView(product: product))),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                          title: const Text('Buang Barang?'),
                                          content: Text('Yakin mau buang ${product.name} dari lapak?'),
                                          actions: [
                                            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Kagak Jadi', style: TextStyle(color: Colors.grey))),
                                            ElevatedButton(
                                              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                              onPressed: () async {
                                                Navigator.pop(context);
                                                await productViewModel.deleteProduct(product.id!);
                                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Barang berhasil dibuang!')));
                                              },
                                              child: const Text('Ya, Buang', style: TextStyle(color: Colors.white)),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.teal,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Tambah Dagangan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => AddProductView()));
        },
      ),
    );
  }
}