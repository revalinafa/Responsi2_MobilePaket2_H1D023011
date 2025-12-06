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
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 120),
        separatorBuilder: (context, index) => const SizedBox(height: 20),
        itemBuilder: (context, index) {
          Produk produk = list[index];
          final categoryColor = ProductCategory.getCategoryColor(
            produk.namaProduk,
          );
          final categoryLightColor = ProductCategory.getCategoryLightColor(
            produk.namaProduk,
          );
          final categoryIcon = ProductCategory.getCategoryIcon(
            produk.namaProduk,
          );
          final categoryName = ProductCategory.getCategoryName(
            produk.namaProduk,
          );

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
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: categoryColor.withOpacity(0.2),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: categoryColor.withOpacity(0.12),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Category Header with Icon
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    decoration: BoxDecoration(
                      color: categoryLightColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(18),
                        topRight: Radius.circular(18),
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(categoryIcon, size: 48, color: categoryColor),
                        const SizedBox(height: 10),
                        Text(
                          categoryName,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: categoryColor,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Product Details
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Kode Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: categoryColor.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: categoryColor.withOpacity(0.3),
                              width: 1.2,
                            ),
                          ),
                          child: Text(
                            "🔖 ${produk.kodeProduk ?? '-'}",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: categoryColor,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        // Nama Produk
                        Text(
                          produk.namaProduk ?? "-",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B5E20),
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Divider
                        Container(
                          height: 1.5,
                          color: categoryColor.withOpacity(0.15),
                        ),
                        const SizedBox(height: 16),
                        // Price Row - Highlighted
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: categoryLightColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: categoryColor.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.local_atm,
                                size: 20,
                                color: categoryColor,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  "Rp ${NumberFormat('#,##0', 'id_ID').format(produk.hargaProduk ?? 0)}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: categoryColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        // Stok Row
                        if (produk.jumlah != null)
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFF00796B,
                                  ).withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.inventory_2,
                                  size: 18,
                                  color: Color(0xFF00796B),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Stok",
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.black.withOpacity(0.6),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "${produk.jumlah} unit",
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF00796B),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        if (produk.jumlah != null) const SizedBox(height: 12),
                        // Tanggal Masuk
                        if (produk.tanggalMasuk != null)
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFF4CAF50,
                                  ).withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.calendar_today,
                                  size: 18,
                                  color: Color(0xFF4CAF50),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Tanggal Masuk",
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.black.withOpacity(0.6),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      DateFormat(
                                        'dd MMM yyyy',
                                        'id_ID',
                                      ).format(produk.tanggalMasuk!),
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF4CAF50),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        if (produk.tanggalMasuk != null)
                          const SizedBox(height: 12),
                        // Tanggal Kedaluwarsa
                        if (produk.tanggalKedaluwarsa != null)
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFFF57F17,
                                  ).withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.warning_rounded,
                                  size: 18,
                                  color: Color(0xFFF57F17),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Kedaluwarsa",
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.black.withOpacity(0.6),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      DateFormat(
                                        'dd MMM yyyy',
                                        'id_ID',
                                      ).format(produk.tanggalKedaluwarsa!),
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFF57F17),
                                      ),
                                    ),
                                  ],
                                ),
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
