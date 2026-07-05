import 'package:flutter/material.dart';
import 'detail_riau.dart';

class HomeRiau extends StatelessWidget {
  const HomeRiau({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kabupaten/Kota Riau")),
      body: ListView(
        children: [
          buildDaerah(
            context,
            "Kabupaten Bengkalis",
            "Bengkalis",
            "assets/images/Lambang_Kabupaten_Bengkalis.png",
            "Kasmarni",
            "7793 km²",
            "573397 Jiwa",
            "11",
            "19",
            "136",
            "https://bengkaliskab.go.id/",
          ),

          buildDaerah(
            context,
            "Kabupaten Siak",
            "Siak Sri Indrapura",
            "assets/images/Lambang_Kabupaten_Siak.png",
            "Afni Z",
            "8275 km²",
            "480000 Jiwa",
            "14",
            "9",
            "122",
            "https://siakkab.go.id",
          ),

          buildDaerah(
            context,
            "Kabupaten Kampar",
            "Bangkinang",
            "assets/images/Lambang_Kabupaten_Kampar.png",
            "Ahmad Yuzar",
            "10928 km²",
            "860000 Jiwa",
            "21",
            "8",
            "242",
            "https://kamparkab.go.id",
          ),

          buildDaerah(
            context,
            "Kabupaten Pelalawan",
            "Pangkalan Kerinci",
            "assets/images/Pelalawan_logo.png",
            "Zukri",
            "13067 km²",
            "420000 Jiwa",
            "12",
            "14",
            "104",
            "https://pelalawankab.go.id",
          ),

          buildDaerah(
            context,
            "Kabupaten Rokan Hulu",
            "Pasir Pengaraian",
            "assets/images/Rohul.png",
            "Anton",
            "7588 km²",
            "560000 Jiwa",
            "16",
            "6",
            "139",
            "https://rohulkab.go.id",
          ),

          buildDaerah(
            context,
            "Kabupaten Rokan Hilir",
            "Bagansiapiapi",
            "assets/images/60px-Lambang_Kabupaten_Rokan_Hilir.png",
            "Bistamam",
            "8881 km²",
            "650000 Jiwa",
            "18",
            "25",
            "159",
            "https://rohilkab.go.id",
          ),

          buildDaerah(
            context,
            "Kabupaten Kepulauan Meranti",
            "Selatpanjang",
            "assets/images/Lambang_kab_Kepulauan_Meranti.png",
            "AKBP (Purn) Asmar",
            "3707 km²",
            "210000 Jiwa",
            "9",
            "5",
            "96",
            "https://merantikab.go.id",
          ),

          buildDaerah(
            context,
            "Kabupaten Kuantan Singingi",
            "Teluk Kuantan",
            "assets/images/Lambang_Kabupaten_Kuantan_Singingi.png",
            "Suhardiman Amby",
            "7656 km²",
            "330000 Jiwa",
            "15",
            "11",
            "218",
            "https://kuansing.go.id",
          ),

          buildDaerah(
            context,
            "Kabupaten Indragiri Hulu",
            "Rengat",
            "assets/images/Lambang_Kab_Indragiri_Hulu.png",
            "Ade Agus Hartanto",
            "8198 km²",
            "450000 Jiwa",
            "14",
            "16",
            "178",
            "https://inhukab.go.id",
          ),

          buildDaerah(
            context,
            "Kabupaten Indragiri Hilir",
            "Tembilahan",
            "assets/images/60px-Lambang_Kabupaten_Rokan_Hilir.png",
            "Herman",
            "12614 km²",
            "700000 Jiwa",
            "20",
            "39",
            "197",
            "https://inhilkab.go.id",
          ),

          buildDaerah(
            context,
            "Kota Dumai",
            "Dumai",
            "assets/images/60px-Lambang_Kota_Dumai.png",
            "Paisal",
            "1727 km²",
            "316000 Jiwa",
            "7",
            "36",
            "0",
            "https://dumaikota.go.id",
          ),

          buildDaerah(
            context,
            "Kota Pekanbaru",
            "Pekanbaru",
            "assets/images/Logo_Kota_Pekanbaru.png",
            "Agung Nugroho",
            "632 km²",
            "1100000 Jiwa",
            "15",
            "83",
            "0",
            "https://pekanbaru.go.id",
          ),
        ],
      ),
    );
  }

  Widget buildDaerah(
    BuildContext context,
    String nama,
    String pusat,
    String logo,
    String kepala,
    String luas,
    String penduduk,
    String kecamatan,
    String kelurahan,
    String desa,
    String website,
  ) {
    return ListTile(
      leading: const Icon(Icons.location_city),
      title: Text(nama),
      subtitle: Text(pusat),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailRiau(
              nama: nama,
              logo: logo,
              pusat: pusat,
              kepala: kepala,
              luas: luas,
              penduduk: penduduk,
              kecamatan: kecamatan,
              kelurahan: kelurahan,
              desa: desa,
              website: website,
            ),
          ),
        );
      },
    );
  }
}
