class Produk {
  final int id;
  final String nama;
  final String kategori;
  final String material;
  final int harga;     // harga dalam IDR
  final String gambar; // path assets

  Produk({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.material,
    required this.harga,
    required this.gambar,
  });

  factory Produk.fromJson(Map<String, dynamic> json) => Produk(
    id: json['id'],
    nama: json['nama'],
    kategori: json['kategori'],
    material: json['material'],
    harga: json['harga'],
    gambar: json['gambar'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama': nama,
    'kategori': kategori,
    'material': material,
    'harga': harga,
    'gambar': gambar,
  };
}
