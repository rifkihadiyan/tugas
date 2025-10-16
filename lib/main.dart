import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const DaftarApp());
}

class DaftarApp extends StatelessWidget {
  const DaftarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pendaftaran Calon Tentara',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      home: const DataAwalPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// =================== 1. HALAMAN DATA AWAL ===================

class DataAwalPage extends StatefulWidget {
  const DataAwalPage({super.key});

  @override
  _DataAwalPageState createState() => _DataAwalPageState();
}

class _DataAwalPageState extends State<DataAwalPage> {
  final _formKey = GlobalKey<FormState>();
  final _asalSekolahController = TextEditingController();
  final _riwayatPenyakitController = TextEditingController();

  void _lanjutkan() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => UploadFotoPage(
            asalSekolah: _asalSekolahController.text,
            riwayatPenyakit: _riwayatPenyakitController.text,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color armyGreen = Color(0xFF556B2F);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Awal Calon Tentara'),
        backgroundColor: armyGreen,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 10,
            color: armyGreen,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Icon(Icons.shield, size: 60, color: Colors.white),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _asalSekolahController,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Asal Sekolah',
                        labelStyle: TextStyle(color: Colors.white),
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.white)),
                      ),
                      validator: (v) =>
                          v!.isEmpty ? 'Asal sekolah wajib diisi' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _riwayatPenyakitController,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Riwayat Penyakit',
                        labelStyle: TextStyle(color: Colors.white),
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.white)),
                      ),
                      validator: (v) =>
                          v!.isEmpty ? 'Riwayat penyakit wajib diisi' : null,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _lanjutkan,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text("Lanjut Upload Foto"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: armyGreen,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =================== 2. HALAMAN UPLOAD FOTO ===================

class UploadFotoPage extends StatefulWidget {
  final String asalSekolah;
  final String riwayatPenyakit;
  const UploadFotoPage({
    super.key,
    required this.asalSekolah,
    required this.riwayatPenyakit,
  });

  @override
  _UploadFotoPageState createState() => _UploadFotoPageState();
}

class _UploadFotoPageState extends State<UploadFotoPage> {
  XFile? _imageFile;
  final ImagePicker _picker = ImagePicker();

  Future<void> _ambilFoto(ImageSource source) async {
    final picked = await _picker.pickImage(source: source);
    if (picked != null) setState(() => _imageFile = picked);
  }

  void _lanjutkan() {
    if (_imageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Upload foto terlebih dahulu!')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FormPendaftaran(
          asalSekolah: widget.asalSekolah,
          riwayatPenyakit: widget.riwayatPenyakit,
          fotoFile: _imageFile!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color armyGreen = Color(0xFF556B2F);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Foto Diri'),
        backgroundColor: armyGreen,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              CircleAvatar(
                radius: 70,
                backgroundColor: armyGreen,
                child: _imageFile == null
                    ? const Icon(Icons.shield, color: Colors.white, size: 60)
                    : ClipOval(
                        child: Image.network(
                          _imageFile!.path,
                          width: 140,
                          height: 140,
                          fit: BoxFit.cover,
                        ),
                      ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () => _ambilFoto(ImageSource.gallery),
                icon: const Icon(Icons.photo),
                label: const Text("Pilih dari Galeri"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: armyGreen,
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: () => _ambilFoto(ImageSource.camera),
                icon: const Icon(Icons.camera_alt),
                label: const Text("Ambil dari Kamera"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: armyGreen,
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: _lanjutkan,
                icon: const Icon(Icons.arrow_forward),
                label: const Text("Lanjut ke Form Pendaftaran"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: armyGreen,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =================== 3. FORM PENDAFTARAN ===================

class FormPendaftaran extends StatefulWidget {
  final String asalSekolah;
  final String riwayatPenyakit;
  final XFile fotoFile;

  const FormPendaftaran({
    super.key,
    required this.asalSekolah,
    required this.riwayatPenyakit,
    required this.fotoFile,
  });

  @override
  _FormPendaftaranState createState() => _FormPendaftaranState();
}

class _FormPendaftaranState extends State<FormPendaftaran> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _umurController = TextEditingController();
  final _tinggiController = TextEditingController();
  String? _jenisKelamin;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RingkasanDataPage(
            nama: _namaController.text,
            umur: _umurController.text,
            jenisKelamin: _jenisKelamin!,
            tinggi: _tinggiController.text,
            asalSekolah: widget.asalSekolah,
            riwayatPenyakit: widget.riwayatPenyakit,
            fotoFile: widget.fotoFile,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color armyGreen = Color(0xFF556B2F);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulir Pendaftaran'),
        backgroundColor: armyGreen,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Card(
            color: armyGreen,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 10,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(widget.fotoFile.path),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Formulir Pendaftaran",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),
                    buildTextField(_namaController, "Nama Lengkap"),
                    const SizedBox(height: 16),
                    buildTextField(_umurController, "Umur",
                        keyboardType: TextInputType.number,
                        validator: (v) {
                      if (v == null || int.tryParse(v) == null) {
                        return 'Umur harus angka';
                      }
                      int u = int.parse(v);
                      if (u < 18 || u > 35) {
                        return 'Umur 18-35 tahun';
                      }
                      return null;
                    }),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      dropdownColor: armyGreen,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Jenis Kelamin',
                        labelStyle: TextStyle(color: Colors.white),
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.white)),
                      ),
                      items: ['Laki-laki', 'Perempuan']
                          .map((e) =>
                              DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) => setState(() => _jenisKelamin = v),
                      validator: (v) =>
                          v == null ? 'Pilih jenis kelamin' : null,
                    ),
                    const SizedBox(height: 16),
                    buildTextField(_tinggiController, "Tinggi Badan (cm)",
                        keyboardType: TextInputType.number, validator: (v) {
                      if (v == null || int.tryParse(v) == null) {
                        return 'Tinggi harus angka';
                      }
                      if (int.parse(v) < 160) {
                        return 'Minimal 160 cm';
                      }
                      return null;
                    }),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _submitForm,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text("Lanjut ke Ringkasan"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: armyGreen,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField(TextEditingController c, String label,
      {TextInputType? keyboardType, String? Function(String?)? validator}) {
    return TextFormField(
      controller: c,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white),
        enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white)),
      ),
      validator: validator ??
          (v) => v == null || v.isEmpty ? '$label wajib diisi' : null,
    );
  }
}

// =================== 4. HALAMAN RINGKASAN DATA ===================

class RingkasanDataPage extends StatelessWidget {
  final String nama, umur, jenisKelamin, tinggi, asalSekolah, riwayatPenyakit;
  final XFile fotoFile;

  const RingkasanDataPage({
    super.key,
    required this.nama,
    required this.umur,
    required this.jenisKelamin,
    required this.tinggi,
    required this.asalSekolah,
    required this.riwayatPenyakit,
    required this.fotoFile,
  });

  @override
  Widget build(BuildContext context) {
    const Color armyGreen = Color(0xFF556B2F);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ringkasan Data'),
        backgroundColor: armyGreen,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(fotoFile.path),
            ),
            const SizedBox(height: 20),
            Text("Nama: $nama", style: const TextStyle(fontSize: 18)),
            Text("Umur: $umur", style: const TextStyle(fontSize: 18)),
            Text("Jenis Kelamin: $jenisKelamin",
                style: const TextStyle(fontSize: 18)),
            Text("Tinggi Badan: $tinggi cm",
                style: const TextStyle(fontSize: 18)),
            Text("Asal Sekolah: $asalSekolah",
                style: const TextStyle(fontSize: 18)),
            Text("Riwayat Penyakit: $riwayatPenyakit",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text('Data berhasil dikonfirmasi!')));
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              icon: const Icon(Icons.check),
              label: const Text("Konfirmasi & Selesai"),
              style: ElevatedButton.styleFrom(
                backgroundColor: armyGreen,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
            )
          ],
        ),
      ),
    );
  }
}
