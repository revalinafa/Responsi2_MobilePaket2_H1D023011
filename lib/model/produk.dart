class Produk {
  String? id;
  String? kodeProduk;
  String? namaProduk;
  int? hargaProduk; // Diganti dari var menjadi int?
  int? jumlah;
  DateTime? tanggalMasuk;
  DateTime? tanggalKedaluwarsa;
  String? kategori;

  Produk({
    this.id,
    this.kodeProduk,
    this.namaProduk,
    this.hargaProduk,
    this.jumlah,
    this.tanggalMasuk,
    this.tanggalKedaluwarsa,
    this.kategori,
  });

  factory Produk.fromJson(Map<String, dynamic> obj) {
    // Memastikan konversi tipe data aman dan menangani null/kosong

    // Helper untuk konversi angka (harga dan jumlah)
    int? parseSafeInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      if (value is String) return int.tryParse(value);
      return null;
    }

    // Mengambil nilai dari obj dengan aman
    final String? tglMasukString = obj['tanggal_masuk'];
    final String? tglKedaluwarsaString = obj['tanggal_kedaluwarsa'];

    return Produk(
      // ID, Kode, dan Nama Produk diperlakukan sebagai String
      id: obj['id'] as String?,
      kodeProduk: obj['kode_produk'] as String?,
      namaProduk: obj['nama_produk'] as String?,

      // Harga dan Jumlah dikonversi menggunakan helper
      hargaProduk: parseSafeInt(obj['harga']),
      jumlah: parseSafeInt(obj['jumlah']),

      // Tanggal dikonversi menggunakan tryParse (sudah benar, tapi di-refactor sedikit)
      tanggalMasuk: tglMasukString != null && tglMasukString.isNotEmpty
          ? DateTime.tryParse(tglMasukString)
          : null,

      tanggalKedaluwarsa:
          tglKedaluwarsaString != null && tglKedaluwarsaString.isNotEmpty
          ? DateTime.tryParse(tglKedaluwarsaString)
          : null,
      kategori: obj['kategori'] as String? ?? obj['nama_produk'] as String?,
    );
  }
}
