class Daerah {
  int? id;
  String nama;
  String pusat;
  String kepalaDaerah;
  String luas;
  String penduduk;
  String kecamatan;
  String kelurahan;
  String desa;
  String website;

  Daerah(
    this.nama,
    this.pusat,
    this.kepalaDaerah,
    this.luas,
    this.penduduk,
    this.kecamatan,
    this.kelurahan,
    this.desa,
    this.website,
  );

  Daerah.fromMap(Map<String, dynamic> map)
    : id = map['id'],
      nama = map['nama'],
      pusat = map['pusat'],
      kepalaDaerah = map['kepalaDaerah'],
      luas = map['luas'],
      penduduk = map['penduduk'],
      kecamatan = map['kecamatan'],
      kelurahan = map['kelurahan'],
      desa = map['desa'],
      website = map['website'];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'pusat': pusat,
      'kepalaDaerah': kepalaDaerah,
      'luas': luas,
      'penduduk': penduduk,
      'kecamatan': kecamatan,
      'kelurahan': kelurahan,
      'desa': desa,
      'website': website,
    };
  }
}
