import 'package:flutter/material.dart';

class ProductCategory {
  static String getCategoryName(String? productName) {
    if (productName == null) return 'Produk';
    final name = productName.toLowerCase().trim();

    // Kategori Ikan & Seafood
    if (name.contains('ikan') ||
        name.contains('udang') ||
        name.contains('cumi') ||
        name.contains('kerang') ||
        name.contains('seafood') ||
        name.contains('salmon') ||
        name.contains('tuna') ||
        name.contains('gurame')) {
      return 'Seafood';
    }

    // Kategori Sayuran & Buah
    if (name.contains('sayur') ||
        name.contains('buah') ||
        name.contains('tomat') ||
        name.contains('wortel') ||
        name.contains('bawang') ||
        name.contains('bayam') ||
        name.contains('cabai') ||
        name.contains('apel') ||
        name.contains('jeruk') ||
        name.contains('pisang') ||
        name.contains('mangga') ||
        name.contains('kentang') ||
        name.contains('brokoli') ||
        name.contains('kubis')) {
      return 'Produk Segar';
    }

    // Kategori Minuman
    if (name.contains('minuman') ||
        name.contains('air') ||
        name.contains('botol') ||
        name.contains('kopi') ||
        name.contains('teh') ||
        name.contains('susu') ||
        name.contains('jus') ||
        name.contains('soda') ||
        name.contains('permen') ||
        name.contains('minum')) {
      return 'Minuman';
    }

    // Kategori Makanan & Snack
    if (name.contains('snack') ||
        name.contains('kacang') ||
        name.contains('keripik') ||
        name.contains('cokelat') ||
        name.contains('permen') ||
        name.contains('makanan') ||
        name.contains('gula') ||
        name.contains('garam') ||
        name.contains('mie') ||
        name.contains('roti') ||
        name.contains('beras') ||
        name.contains('minyak') ||
        name.contains('kecap')) {
      return 'Makanan & Minuman';
    }

    // Kategori Daging
    if (name.contains('daging') ||
        name.contains('ayam') ||
        name.contains('sapi') ||
        name.contains('babi') ||
        name.contains('telur')) {
      return 'Daging & Telur';
    }

    // Kategori Pakaian & Tekstil
    if (name.contains('baju') ||
        name.contains('pakaian') ||
        name.contains('celana') ||
        name.contains('kaos') ||
        name.contains('kemeja') ||
        name.contains('hanger') ||
        name.contains('kain') ||
        name.contains('tekstil') ||
        name.contains('bahan')) {
      return 'Pakaian & Tekstil';
    }

    // Kategori Furniture & Rumah Tangga
    if (name.contains('kasur') ||
        name.contains('furniture') ||
        name.contains('kursi') ||
        name.contains('meja') ||
        name.contains('sofa') ||
        name.contains('lemari') ||
        name.contains('tempat tidur')) {
      return 'Furniture';
    }

    // Kategori Barang Rumah Tangga Lainnya
    if (name.contains('deterjen') ||
        name.contains('sabun') ||
        name.contains('tissue') ||
        name.contains('serbet') ||
        name.contains('barang rumah') ||
        name.contains('pembersih') ||
        name.contains('sikat') ||
        name.contains('pel')) {
      return 'Rumah Tangga';
    }

    // Default - gunakan emoji dan label umum
    return 'Produk Lainnya';
  }

  static IconData getCategoryIcon(String? productName) {
    final category = getCategoryName(productName);

    switch (category) {
      case 'Seafood':
        return Icons.set_meal;
      case 'Produk Segar':
        return Icons.local_florist;
      case 'Minuman':
        return Icons.local_drink;
      case 'Makanan & Minuman':
        return Icons.fastfood;
      case 'Daging & Telur':
        return Icons.favorite;
      case 'Pakaian & Tekstil':
        return Icons.checkroom;
      case 'Furniture':
        return Icons.chair;
      case 'Rumah Tangga':
        return Icons.home;
      default:
        return Icons.shopping_bag;
    }
  }

  static Color getCategoryColor(String? productName) {
    final category = getCategoryName(productName);

    switch (category) {
      case 'Seafood':
        return const Color(0xFF00897B);
      case 'Produk Segar':
        return const Color(0xFF7CB342);
      case 'Minuman':
        return const Color(0xFF1976D2);
      case 'Makanan & Minuman':
        return const Color(0xFFE65100);
      case 'Daging & Telur':
        return const Color(0xFFC2185B);
      case 'Pakaian & Tekstil':
        return const Color(0xFF7B1FA2);
      case 'Furniture':
        return const Color(0xFF5D4037);
      case 'Rumah Tangga':
        return const Color(0xFF6D4C41);
      default:
        return const Color(0xFF2E7D32);
    }
  }

  static Color getCategoryLightColor(String? productName) {
    final color = getCategoryColor(productName);
    return color.withOpacity(0.12);
  }
}
