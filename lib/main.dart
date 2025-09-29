import 'package:flutter/material.dart';

void main() {
  runApp(const GaleriApp());
}

class GaleriApp extends StatelessWidget {
  const GaleriApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Galeri Karya Mahasiswa",
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      home: const HalamanUtama(),
    );
  }
}

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Galeri Karya Mahasiswa"),
        backgroundColor: Colors.grey,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          banner("HEADER / BANNER", tinggi: 120),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const HalamanDaftarKarya()));
                  },
                  child: menu("Karya Mahasiswa"),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const HalamanDaftarMahasiswa()));
                  },
                  child: menu("Profil Mahasiswa"),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Text("Karya Terbaru (Preview)",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          karya("Kotak Preview Karya 1", "Mahasiswa A"),
          karya("Kotak Preview Karya 2", "Mahasiswa B"),
        ],
      ),
    );
  }
}

class HalamanDaftarKarya extends StatelessWidget {
  const HalamanDaftarKarya({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Karya"), backgroundColor: Colors.grey),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GestureDetector(
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const HalamanDetailKarya())),
              child: karya("Judul Karya 1", "Mahasiswa A")),
          GestureDetector(
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const HalamanDetailKarya())),
              child: karya("Judul Karya 2", "Mahasiswa B")),
          GestureDetector(
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const HalamanDetailKarya())),
              child: karya("Judul Karya 3", "Mahasiswa C")),
        ],
      ),
    );
  }
}

class HalamanDetailKarya extends StatelessWidget {
  const HalamanDetailKarya({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Karya"), backgroundColor: Colors.grey),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          banner("Gambar Karya", tinggi: 250),
          const SizedBox(height: 20),
          const Text("Judul Karya",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text("Oleh: Nama Mahasiswa",
              style: TextStyle(fontStyle: FontStyle.italic)),
          const SizedBox(height: 10),
          const Text(
            "Deskripsi karya ditulis di sini...",
            textAlign: TextAlign.justify,
          ),
        ],
      ),
    );
  }
}

class HalamanDaftarMahasiswa extends StatelessWidget {
  const HalamanDaftarMahasiswa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Mahasiswa"), backgroundColor: Colors.grey),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GestureDetector(
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const HalamanDetailProfil())),
              child: mahasiswa("Mahasiswa A", "12345678")),
          GestureDetector(
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const HalamanDetailProfil())),
              child: mahasiswa("Mahasiswa B", "87654321")),
          GestureDetector(
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const HalamanDetailProfil())),
              child: mahasiswa("Mahasiswa C", "11223344")),
        ],
      ),
    );
  }
}

class HalamanDetailProfil extends StatelessWidget {
  const HalamanDetailProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Profil"), backgroundColor: Colors.grey),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          banner("Foto Mahasiswa", tinggi: 200),
          const SizedBox(height: 20),
          const Text("NAMA: Nama Lengkap",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text("NIM: XXXXX"),
          const Text("Prodi: Informatika"),
          const SizedBox(height: 10),
          const Text("Deskripsi mahasiswa..."),
          const SizedBox(height: 15),
          const Text("Daftar Karya:",
              style: TextStyle(fontWeight: FontWeight.bold)),
          karya("Karya Mahasiswa A1", "Mahasiswa X"),
          karya("Karya Mahasiswa A2", "Mahasiswa X"),
        ],
      ),
    );
  }
}

Widget banner(String text, {double tinggi = 100}) {
  return Container(
    height: tinggi,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.black45, width: 2),
      borderRadius: BorderRadius.circular(8),
      color: Colors.grey[200],
    ),
    child: Text(text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
  );
}

Widget menu(String text) {
  return Container(
    height: 100,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.black45, width: 2),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
  );
}

Widget karya(String judul, String pembuat) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 8),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.black45, width: 2),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(judul, style: const TextStyle(fontWeight: FontWeight.bold)),
      Text("Oleh: $pembuat"),
    ]),
  );
}

Widget mahasiswa(String nama, String nim) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 8),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.black45, width: 2),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(nama, style: const TextStyle(fontWeight: FontWeight.bold)),
      Text("NIM: $nim"),
    ]),
  );
}
