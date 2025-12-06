import 'dart:convert';
import 'package:responsi2/helpers/api.dart';
import 'package:responsi2/helpers/api_url.dart';
import 'package:responsi2/model/produk.dart';

class ProdukBloc {
  // GET: Ambil semua produk
  static Future<List<Produk>> getProduks() async {
    String apiUrl = ApiUrl.listProduk;

    var response = await Api().get(apiUrl);
    var jsonObj = json.decode(response.body);

    List<dynamic> listProduk = (jsonObj as Map<String, dynamic>)['data'];
    List<Produk> produks = [];

    for (int i = 0; i < listProduk.length; i++) {
      produks.add(Produk.fromJson(listProduk[i]));
    }

    return produks;
  } // POST: Tambah produk

  static Future addProduk({Produk? produk}) async {
    String apiUrl = ApiUrl.createProduk;

    var body = {
      "kode_produk": produk!.kodeProduk,
      "nama_produk": produk.namaProduk,
      "harga": produk.hargaProduk ?? 0,
      "jumlah": produk.jumlah ?? 0,
      "kategori": produk.kategori ?? 'Produk Lainnya',
      "tanggal_masuk": produk.tanggalMasuk?.toIso8601String(),
      "tanggal_kedaluwarsa": produk.tanggalKedaluwarsa?.toIso8601String(),
    };

    // Use JSON POST so backend receives numeric types and date strings properly
    var response = await Api().postJson(apiUrl, body);
    var jsonObj = json.decode(response.body);
    return jsonObj['status'];
  }

  // PUT: Update produk
  static Future updateProduk({required Produk produk}) async {
    String apiUrl = ApiUrl.updateProduk(int.parse(produk.id!));

    var body = {
      "kode_produk": produk.kodeProduk,
      "nama_produk": produk.namaProduk,
      "harga": produk.hargaProduk ?? 0,
      "jumlah": produk.jumlah ?? 0,
      "kategori": produk.kategori ?? 'Produk Lainnya',
      "tanggal_masuk": produk.tanggalMasuk?.toIso8601String(),
      "tanggal_kedaluwarsa": produk.tanggalKedaluwarsa?.toIso8601String(),
    };

    var response = await Api().put(apiUrl, jsonEncode(body));
    var jsonObj = json.decode(response.body);
    return jsonObj['status'];
  }

  // DELETE: Hapus produk
  static Future<bool> deleteProduk({int? id}) async {
    String apiUrl = ApiUrl.deleteProduk(id!);

    var response = await Api().delete(apiUrl);
    var jsonObj = json.decode(response.body);

    return (jsonObj as Map<String, dynamic>)['data'];
  }
}
