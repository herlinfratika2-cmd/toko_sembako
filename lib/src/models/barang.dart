class Barang {
  Barang({
    this.id,
    required this.nama,
    required this.harga,
    required this.stok,
    required this.satuan,
  });

  final int? id;
  final String nama;
  final int harga;
  final int stok;
  final String satuan;

  factory Barang.fromRow(List<dynamic> row) {
    return Barang(
      id: int.parse(row[0].toString()),
      nama: row[1].toString(),
      harga: int.parse(row[2].toString()),
      stok: int.parse(row[3].toString()),
      satuan: row[4].toString(),
    );
  }

  @override
  String toString() => '$id. $nama | Rp$harga | stok $stok $satuan';
}