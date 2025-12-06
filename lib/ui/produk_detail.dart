import 'package:flutter/material.dart';
import 'package:responsi2/bloc/produk_bloc.dart';
import 'package:responsi2/model/produk.dart';
import 'package:responsi2/ui/produk_form.dart';
import 'package:responsi2/ui/produk_page.dart';
import 'package:responsi2/widget/warning_dialog.dart';
import 'package:responsi2/helpers/product_category.dart';
import 'package:intl/intl.dart';

// ignore: must_be_immutable
class ProdukDetail extends StatefulWidget {
  Produk? produk;
  ProdukDetail({Key? key, this.produk}) : super(key: key);

  @override
  _ProdukDetailState createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  @override
  Widget build(BuildContext context) {
    final categoryColor = ProductCategory.getCategoryColor(
      widget.produk!.namaProduk,
    );
    final categoryLightColor = ProductCategory.getCategoryLightColor(
      widget.produk!.namaProduk,
    );
    final categoryIcon = ProductCategory.getCategoryIcon(
      widget.produk!.namaProduk,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk Revalina Mart'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section with Category Icon
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    categoryColor.withOpacity(0.1),
                    categoryColor.withOpacity(0.05),
                  ],
                ),
                border: Border(
                  bottom: BorderSide(
                    color: categoryColor.withOpacity(0.2),
                    width: 2,
                  ),
                ),
              ),
              child: Column(
                children: [
                  // Circular Icon Header
                  Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: categoryLightColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: categoryColor.withOpacity(0.3),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: categoryColor.withOpacity(0.2),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Icon(categoryIcon, size: 64, color: categoryColor),
                  ),
                  const SizedBox(height: 24),
                  // Nama Produk
                  Text(
                    widget.produk!.namaProduk ?? "-",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: categoryColor,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Kode Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: categoryColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: categoryColor.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.qr_code_2, size: 16, color: categoryColor),
                        const SizedBox(width: 8),
                        Text(
                          widget.produk!.kodeProduk ?? '-',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: categoryColor,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Content Section
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Price Card - Premium Style
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [categoryColor.withOpacity(0.9), categoryColor],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: categoryColor.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "HARGA PRODUK",
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.white.withOpacity(0.85),
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(
                              Icons.local_atm,
                              size: 36,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                NumberFormat.currency(
                                  locale: 'id_ID',
                                  symbol: 'Rp ',
                                  decimalDigits: 0,
                                ).format(widget.produk!.hargaProduk ?? 0),
                                style: const TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  // Info Grid - 3 Cards
                  Column(
                    children: [
                      // Stok Card
                      _buildInfoCard(
                        icon: Icons.inventory_2,
                        title: "Stok / Jumlah",
                        value: "${widget.produk!.jumlah ?? 0} unit",
                        bgColor: const Color(0xFF00796B),
                        bgLight: const Color(0xFFE0F2F1),
                      ),
                      const SizedBox(height: 16),
                      // Tanggal Masuk Card
                      if (widget.produk!.tanggalMasuk != null)
                        _buildInfoCard(
                          icon: Icons.calendar_today,
                          title: "Tanggal Masuk",
                          value: DateFormat(
                            'dd/MM/yyyy',
                          ).format(widget.produk!.tanggalMasuk!),
                          bgColor: const Color(0xFF4CAF50),
                          bgLight: const Color(0xFFC8E6C9),
                        ),
                      if (widget.produk!.tanggalMasuk != null)
                        const SizedBox(height: 16),
                      // Tanggal Kedaluwarsa Card
                      if (widget.produk!.tanggalKedaluwarsa != null)
                        _buildInfoCard(
                          icon: Icons.warning_rounded,
                          title: "Tanggal Kedaluwarsa",
                          value: DateFormat(
                            'dd/MM/yyyy',
                          ).format(widget.produk!.tanggalKedaluwarsa!),
                          bgColor: const Color(0xFFF57F17),
                          bgLight: const Color(0xFFFFF3E0),
                        ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  // Edit & Delete Buttons
                  _tombolHapusEdit(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color bgColor,
    required Color bgLight,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgLight,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: bgColor.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: bgColor.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, size: 28, color: bgColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: bgColor.withOpacity(0.7),
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: bgColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tombolHapusEdit() {
    return Row(
      children: [
        // Tombol Edit
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 4,
            ),
            icon: const Icon(Icons.edit_rounded, size: 22),
            label: const Text(
              "UBAH",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProdukForm(produk: widget.produk!),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 14),
        // Tombol Hapus
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD32F2F),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 4,
            ),
            icon: const Icon(Icons.delete_rounded, size: 22),
            label: const Text(
              "HAPUS",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            onPressed: () => confirmHapus(),
          ),
        ),
      ],
    );
  }

  void confirmHapus() {
    AlertDialog alertDialog = AlertDialog(
      title: const Text("Hapus Produk"),
      content: const Text("Yakin ingin menghapus data ini?"),
      backgroundColor: const Color(0xFFF1F8F6),
      actions: [
        OutlinedButton(
          child: const Text("Batal"),
          onPressed: () => Navigator.pop(context),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD32F2F),
          ),
          child: const Text("Ya, Hapus"),
          onPressed: () {
            ProdukBloc.deleteProduk(id: int.parse(widget.produk!.id!)).then(
              (value) => {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const ProdukPage()),
                ),
              },
              onError: (error) {
                Navigator.pop(context);
                showDialog(
                  context: context,
                  builder: (BuildContext context) => const WarningDialog(
                    description: "Hapus gagal, silahkan coba lagi",
                  ),
                );
              },
            );
          },
        ),
      ],
    );
    showDialog(builder: (context) => alertDialog, context: context);
  }
}
