import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:responsi2/bloc/produk_bloc.dart';
import 'package:responsi2/model/produk.dart';
import 'package:responsi2/helpers/product_category.dart';
import 'package:responsi2/ui/produk_page.dart';
import 'package:responsi2/widget/warning_dialog.dart';

// ignore: must_be_immutable
class ProdukForm extends StatefulWidget {
  Produk? produk;
  ProdukForm({Key? key, this.produk}) : super(key: key);
  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String judul = "TAMBAH PRODUK";
  String tombolSubmit = "SIMPAN";
  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();
  final _jumlahTextboxController = TextEditingController();
  final _tanggalMasukController = TextEditingController();
  final _tanggalKedaluwarsaController = TextEditingController();

  // Kategori field
  String? _selectedKategori;
  final List<String> _categories = [
    'Seafood',
    'Produk Segar',
    'Minuman',
    'Makanan & Minuman',
    'Daging & Telur',
    'Pakaian & Tekstil',
    'Furniture',
    'Rumah Tangga',
    'Produk Lainnya',
  ];

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    // Initialize date formatting untuk locale ID
    try {
      await initializeDateFormatting('id_ID', null);
    } catch (e) {
      // Ignore if already initialized
    }

    // Now set the data after date formatting is ready
    if (mounted) {
      setState(() {
        isUpdate();
      });
    }
  }

  isUpdate() {
    if (widget.produk != null) {
      judul = "UBAH PRODUK REVALINA MART";
      tombolSubmit = "UBAH";
      _kodeProdukTextboxController.text = widget.produk!.kodeProduk ?? '';
      _namaProdukTextboxController.text = widget.produk!.namaProduk ?? '';
      _hargaProdukTextboxController.text =
          widget.produk!.hargaProduk?.toString() ?? '';
      _jumlahTextboxController.text = widget.produk!.jumlah?.toString() ?? '';

      // Set kategori dengan validation - jika tidak ada di list, default ke 'Produk Lainnya'
      String kategoriValue = widget.produk!.kategori ?? 'Produk Lainnya';
      if (_categories.contains(kategoriValue)) {
        _selectedKategori = kategoriValue;
      } else {
        // Fallback ke Produk Lainnya jika value tidak ada di list
        _selectedKategori = 'Produk Lainnya';
      }

      if (widget.produk!.tanggalMasuk != null) {
        _tanggalMasukController.text = DateFormat(
          'yyyy-MM-dd',
        ).format(widget.produk!.tanggalMasuk!);
      }
      if (widget.produk!.tanggalKedaluwarsa != null) {
        _tanggalKedaluwarsaController.text = DateFormat(
          'yyyy-MM-dd',
        ).format(widget.produk!.tanggalKedaluwarsa!);
      }
    } else {
      judul = "TAMBAH PRODUK REVALINA MART";
      tombolSubmit = "SIMPAN";
      _selectedKategori = 'Produk Lainnya';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 20),
                Text(
                  judul,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B5E20),
                  ),
                ),
                const SizedBox(height: 30),
                _kodeProdukTextField(),
                const SizedBox(height: 16),
                _namaProdukTextField(),
                const SizedBox(height: 16),
                _categoryDropdown(),
                const SizedBox(height: 16),
                _hargaProdukTextField(),
                const SizedBox(height: 16),
                _jumlahTextField(),
                const SizedBox(height: 16),
                _tanggalMasukField(),
                const SizedBox(height: 16),
                _tanggalKedaluwarsaField(),
                const SizedBox(height: 32),
                _buttonSubmit(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //Membuat Textbox Kode Produk dengan Icon
  Widget _kodeProdukTextField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Kode Produk",
        prefixIcon: const Icon(Icons.qr_code_2, color: Color(0xFF2E7D32)),
        labelStyle: const TextStyle(color: Color(0xFF2E7D32)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
        ),
        filled: true,
        fillColor: const Color(0xFFF1F8F6),
      ),
      keyboardType: TextInputType.text,
      controller: _kodeProdukTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Kode Produk harus diisi";
        }
        return null;
      },
    );
  }

  //Membuat Textbox Nama Produk dengan Icon
  Widget _namaProdukTextField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Nama Produk",
        prefixIcon: const Icon(Icons.label, color: Color(0xFF2E7D32)),
        labelStyle: const TextStyle(color: Color(0xFF2E7D32)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
        ),
        filled: true,
        fillColor: const Color(0xFFF1F8F6),
      ),
      keyboardType: TextInputType.text,
      controller: _namaProdukTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Nama Produk harus diisi";
        }
        return null;
      },
    );
  }

  //Membuat Textbox Harga Produk dengan Icon
  Widget _hargaProdukTextField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Harga",
        prefixIcon: const Icon(Icons.attach_money, color: Color(0xFF43A047)),
        labelStyle: const TextStyle(color: Color(0xFF2E7D32)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
        ),
        filled: true,
        fillColor: const Color(0xFFF1F8F6),
      ),
      keyboardType: TextInputType.number,
      controller: _hargaProdukTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Harga harus diisi";
        }
        return null;
      },
    );
  }

  Widget _jumlahTextField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Jumlah",
        prefixIcon: const Icon(Icons.inventory_2, color: Color(0xFF00796B)),
        labelStyle: const TextStyle(color: Color(0xFF2E7D32)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
        ),
        filled: true,
        fillColor: const Color(0xFFF1F8F6),
      ),
      keyboardType: TextInputType.number,
      controller: _jumlahTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Jumlah harus diisi";
        }
        return null;
      },
    );
  }

  Widget _tanggalMasukField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Tanggal Masuk",
        prefixIcon: const Icon(Icons.calendar_today, color: Color(0xFF4CAF50)),
        suffixIcon: const Icon(Icons.event_note, color: Color(0xFF2E7D32)),
        labelStyle: const TextStyle(color: Color(0xFF2E7D32)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
        ),
        filled: true,
        fillColor: const Color(0xFFF1F8F6),
      ),
      controller: _tanggalMasukController,
      readOnly: true,
      onTap: () async {
        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2101),
        );
        if (pickedDate != null) {
          setState(() {
            _tanggalMasukController.text = DateFormat(
              'yyyy-MM-dd',
            ).format(pickedDate);
          });
        }
      },
    );
  }

  Widget _tanggalKedaluwarsaField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: "Tanggal Kedaluwarsa",
        prefixIcon: const Icon(Icons.warning_rounded, color: Color(0xFFF57F17)),
        suffixIcon: const Icon(Icons.event, color: Color(0xFF2E7D32)),
        labelStyle: const TextStyle(color: Color(0xFF2E7D32)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
        ),
        filled: true,
        fillColor: const Color(0xFFF1F8F6),
      ),
      controller: _tanggalKedaluwarsaController,
      readOnly: true,
      onTap: () async {
        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2101),
        );
        if (pickedDate != null) {
          setState(() {
            _tanggalKedaluwarsaController.text = DateFormat(
              'yyyy-MM-dd',
            ).format(pickedDate);
          });
        }
      },
    );
  }

  Widget _categoryDropdown() {
    // Ensure value is always in the list, otherwise use default
    String? displayValue = _selectedKategori;
    if (displayValue == null || !_categories.contains(displayValue)) {
      displayValue = 'Produk Lainnya';
      _selectedKategori = displayValue;
    }

    return DropdownButtonFormField<String>(
      value: displayValue,
      decoration: InputDecoration(
        labelText: "Kategori Produk",
        prefixIcon: const Icon(Icons.category, color: Color(0xFF2E7D32)),
        labelStyle: const TextStyle(color: Color(0xFF2E7D32)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8E6C9), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
        ),
        filled: true,
        fillColor: const Color(0xFFF1F8F6),
      ),
      items: _categories.map((String category) {
        return DropdownMenuItem<String>(
          value: category,
          child: Row(
            children: [
              Icon(
                ProductCategory.getCategoryIcon(category),
                size: 20,
                color: ProductCategory.getCategoryColor(category),
              ),
              const SizedBox(width: 8),
              Text(category),
            ],
          ),
        );
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          _selectedKategori = newValue ?? 'Produk Lainnya';
        });
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Kategori harus dipilih";
        }
        return null;
      },
    );
  }

  //Membuat Tombol Simpan/Ubah
  Widget _buttonSubmit() {
    return OutlinedButton(
      child: Text(tombolSubmit),
      onPressed: () {
        var validate = _formKey.currentState!.validate();
        if (validate) {
          if (!_isLoading) {
            if (widget.produk != null) {
              //kondisi update produk
              ubah();
            } else {
              //kondisi tambah produk
              simpan();
            }
          }
        }
      },
    );
  }

  simpan() {
    setState(() {
      _isLoading = true;
    });
    try {
      Produk createProduk = Produk(id: null);
      createProduk.kodeProduk = _kodeProdukTextboxController.text;
      createProduk.namaProduk = _namaProdukTextboxController.text;
      createProduk.hargaProduk = int.parse(_hargaProdukTextboxController.text);
      createProduk.jumlah = int.parse(_jumlahTextboxController.text);
      createProduk.kategori = _selectedKategori ?? 'Produk Lainnya';
      createProduk.tanggalMasuk = _tanggalMasukController.text.isNotEmpty
          ? DateTime.parse(_tanggalMasukController.text)
          : null;
      createProduk.tanggalKedaluwarsa =
          _tanggalKedaluwarsaController.text.isNotEmpty
          ? DateTime.parse(_tanggalKedaluwarsaController.text)
          : null;
      ProdukBloc.addProduk(produk: createProduk).then(
        (value) {
          print('DEBUG: Save response value: $value');
          showDialog(
            context: context,
            builder: (BuildContext context) => AlertDialog(
              title: const Text('Sukses'),
              content: Text('Produk berhasil disimpan.\nResponse: $value'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (BuildContext context) => const ProdukPage(),
                      ),
                    );
                  },
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        },
        onError: (error) {
          print('DEBUG: Save error: $error');
          showDialog(
            context: context,
            builder: (BuildContext context) => AlertDialog(
              title: const Text('Error'),
              content: Text('Simpan gagal:\n$error'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        },
      );
    } catch (e) {
      showDialog(
        context: context,
        builder: (BuildContext context) =>
            WarningDialog(description: "Error: ${e.toString()}"),
      );
    }
    setState(() {
      _isLoading = false;
    });
  }

  ubah() {
    setState(() {
      _isLoading = true;
    });
    try {
      Produk updateProduk = Produk(id: widget.produk!.id!);
      updateProduk.kodeProduk = _kodeProdukTextboxController.text;
      updateProduk.namaProduk = _namaProdukTextboxController.text;
      updateProduk.hargaProduk = int.parse(_hargaProdukTextboxController.text);
      updateProduk.jumlah = int.parse(_jumlahTextboxController.text);
      updateProduk.kategori = _selectedKategori ?? 'Produk Lainnya';
      updateProduk.tanggalMasuk = _tanggalMasukController.text.isNotEmpty
          ? DateTime.parse(_tanggalMasukController.text)
          : null;
      updateProduk.tanggalKedaluwarsa =
          _tanggalKedaluwarsaController.text.isNotEmpty
          ? DateTime.parse(_tanggalKedaluwarsaController.text)
          : null;
      ProdukBloc.updateProduk(produk: updateProduk).then(
        (value) {
          print('DEBUG: Update response value: $value');
          showDialog(
            context: context,
            builder: (BuildContext context) => AlertDialog(
              title: const Text('Sukses'),
              content: Text('Produk berhasil diubah.\nResponse: $value'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (BuildContext context) => const ProdukPage(),
                      ),
                    );
                  },
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        },
        onError: (error) {
          print('DEBUG: Update error: $error');
          showDialog(
            context: context,
            builder: (BuildContext context) => AlertDialog(
              title: const Text('Error'),
              content: Text('Ubah gagal:\n$error'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        },
      );
    } catch (e) {
      showDialog(
        context: context,
        builder: (BuildContext context) =>
            WarningDialog(description: "Error: ${e.toString()}"),
      );
    }
    setState(() {
      _isLoading = false;
    });
  }
}
