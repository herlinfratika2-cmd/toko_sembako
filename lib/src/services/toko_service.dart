import '../models/barang.dart';
import '../repositories/barang_repository.dart';

String? cekBarang(Barang b) {
  if (b.nama.trim().isEmpty || b.nama.length > 120) return 'Nama tidak valid.';
  if (b.harga <= 0) return 'Harga harus lebih dari 0.';
  if (b.stok < 0) return 'Stok tidak boleh minus.';
  if (b.satuan.trim().isEmpty || b.satuan.length > 20) {
    return 'Satuan tidak valid.';
  }
  return null;
}

class TokoService {
  TokoService(this.repository);
  final BarangRepository repository;

  Future<void> tambah(Barang b) => repository.tambah(b);
  Future<List<Barang>> semua() => repository.semua();
  Future<bool> ubah(Barang b) => repository.ubah(b);
  Future<bool> hapus(int id) => repository.hapus(id);

  Future<int> totalNilaiStok() async {
    final data = await semua();
    return data.fold<int>(0, (jumlah, b) => jumlah + b.harga * b.stok);
  }
}