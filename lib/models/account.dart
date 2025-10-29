class Account {
  final String nama;
  final String nim;
  final String? fotoPath; // optional (file path atau asset)
  String? kesan;
  String? pesan;

  Account({required this.nama, required this.nim, this.fotoPath, this.kesan, this.pesan});

  factory Account.fromJson(Map<String, dynamic> j) => Account(
    nama: j['nama'],
    nim: j['nim'],
    fotoPath: j['fotoPath'],
    kesan: j['kesan'],
    pesan: j['pesan'],
  );

  Map<String, dynamic> toJson() => {
    'nama': nama,
    'nim': nim,
    'fotoPath': fotoPath,
    'kesan': kesan,
    'pesan': pesan,
  };
}

