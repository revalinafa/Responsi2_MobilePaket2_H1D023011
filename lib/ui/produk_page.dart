import 'package:flutter/material.dart';
import 'package:responsi2/bloc/logout_bloc.dart';
import 'package:responsi2/bloc/produk_bloc.dart';
import 'package:responsi2/model/produk.dart';
import 'package:responsi2/ui/login_page.dart';
import 'package:responsi2/ui/produk_form.dart';
import 'package:responsi2/ui/produk_detail.dart';
import 'package:responsi2/helpers/product_category.dart';
import 'package:intl/intl.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({Key? key}) : super(key: key);

  @override
  _ProdukPageState createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  late Future<List<Produk>> _listProduk;

  @override
  void initState() {
    super.initState();
    _listProduk = ProdukBloc.getProduks();
  }

  // refresh data
  Future refreshData() async {
    setState(() {
      _listProduk = ProdukBloc.getProduks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.inventory_2, size: 28),
            SizedBox(width: 8),
            Text("Data Produk Revalina Mart"),
          ],
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              refreshData();
            },
          ),
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              LogoutBloc.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onPressed: () async {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProdukForm()),
          ).then((value) {
            refreshData();
          });
        },
        icon: const Icon(Icons.add_circle_outline),
        label: const Text("Tambah Produk RevalinaMart"),
      ),

      body: FutureBuilder<List<Produk>>(
        future: _listProduk,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF2E7D32)),
            );
          }
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text(
                    "Terjadi kesalahan, coba lagi",
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.refresh),
                    label: const Text("Coba Ulang"),
                    onPressed: () {
                      refreshData();
                    },
                  ),
                ],
              ),
            );
          }
          if (snapshot.hasData && snapshot.data != null) {
            if (snapshot.data!.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.shopping_bag_outlined,
                      size: 96,
                      color: Color(0xFFC8E6C9),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Tidak ada produk",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Mulai dengan menambahkan produk baru",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              );
            }
            return ListProduk(list: snapshot.data!);
          }
          return const Center(child: Text("Data produk tidak ditemukan."));
        },
      ),
    );
  }
}

class ListProduk extends StatelessWidget {
  final List<Produk> list;
  const ListProduk({Key? key, required this.list}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF8FDF6), Color(0xFFFFFFFF)],
        ),
      ),
      child: ListView.separated(
        itemCount: list.length,
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          Produk produk = list[index];

          // Gunakan ProductCategory untuk consistency
          final categoryColor = ProductCategory.getCategoryColor(
            produk.kategori ?? produk.namaProduk,
          );
          final categoryIcon = ProductCategory.getCategoryIcon(
            produk.kategori ?? produk.namaProduk,
          );
          final bgColor = categoryColor.withOpacity(0.1);

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProdukDetail(produk: produk),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: categoryColor.withOpacity(0.3),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: categoryColor.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Top colored bar with icon from ProductCategory
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(14),
                        topRight: Radius.circular(14),
                      ),
                    ),
                    child: Center(
                      child: Icon(categoryIcon, size: 40, color: categoryColor),
                    ),
                  ),
                  // Content area
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Kategori badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: categoryColor.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                ProductCategory.getCategoryName(
                                  produk.kategori ?? produk.namaProduk,
                                ),
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: categoryColor,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            // Kode produk dengan badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: categoryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                "Kode: ${produk.kodeProduk ?? '-'}",
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: categoryColor,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            // Nama produk
                            Text(
                              produk.namaProduk ?? "-",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B5E20),
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                        // Info section
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Divider(height: 8, thickness: 1),
                            const SizedBox(height: 6),
                            // Harga
                            Row(
                              children: [
                                Icon(
                                  Icons.attach_money,
                                  size: 16,
                                  color: categoryColor,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    "Rp ${produk.hargaProduk ?? 0}",
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: categoryColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            // Stok
                            if (produk.jumlah != null)
                              Row(
                                children: [
                                  Icon(
                                    Icons.inventory_2,
                                    size: 16,
                                    color: categoryColor,
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      "Stok: ${produk.jumlah} unit",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: categoryColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            if (produk.jumlah != null)
                              const SizedBox(height: 3),
                            // Tanggal Masuk
                            if (produk.tanggalMasuk != null)
                              Row(
                                children: [
                                  const Icon(
                                    Icons.login,
                                    size: 16,
                                    color: Color(0xFF4CAF50),
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      "Masuk: ${DateFormat('dd/MM/yyyy').format(produk.tanggalMasuk!)}",
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.black54,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            if (produk.tanggalMasuk != null)
                              const SizedBox(height: 3),
                            // Tanggal Kedaluwarsa
                            if (produk.tanggalKedaluwarsa != null)
                              Row(
                                children: [
                                  const Icon(
                                    Icons.warning_rounded,
                                    size: 16,
                                    color: Color(0xFFF57F17),
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      "Exp: ${DateFormat('dd/MM/yyyy').format(produk.tanggalKedaluwarsa!)}",
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.black54,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
