import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailRiau extends StatelessWidget {
  final String nama;
  final String logo;
  final String pusat;
  final String kepala;
  final String luas;
  final String penduduk;
  final String kecamatan;
  final String kelurahan;
  final String desa;
  final String website;

  const DetailRiau({
    super.key,
    required this.nama,
    required this.logo,
    required this.pusat,
    required this.kepala,
    required this.luas,
    required this.penduduk,
    required this.kecamatan,
    required this.kelurahan,
    required this.desa,
    required this.website,
  });

  Future<void> bukaWebsite() async {
    await launchUrl(Uri.parse(website));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(nama), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(logo, height: 100),
              const SizedBox(height: 20),
              Text("Nama : $nama", textAlign: TextAlign.center),
              Text("Pusat Pemerintahan : $pusat", textAlign: TextAlign.center),
              Text("Bupati/Walikota : $kepala", textAlign: TextAlign.center),
              Text("Luas Wilayah : $luas", textAlign: TextAlign.center),
              Text("Jumlah Penduduk : $penduduk", textAlign: TextAlign.center),
              Text(
                "Jumlah Kecamatan : $kecamatan",
                textAlign: TextAlign.center,
              ),
              Text(
                "Jumlah Kelurahan : $kelurahan",
                textAlign: TextAlign.center,
              ),
              Text("Jumlah Desa : $desa", textAlign: TextAlign.center),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: bukaWebsite,
                child: const Text("Buka Website Resmi"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
