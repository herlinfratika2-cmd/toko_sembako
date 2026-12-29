import 'package:test/test.dart';
import 'package:toko_sembako/src/models/barang.dart';
import 'package:toko_sembako/src/repositories/barang_repository.dart';
import 'package:toko_sembako/src/services/toko_service.dart';

// database tiruan, jadi test tidak butuh MySQL
class FakeRepo implements BarangRepository {
  final data = <Barang>[];
  int nextId = 1;

  @override
  Future<void> tambah(Barang b) async {
    data.add(Barang(
        id: nextId++,
        nama: b.nama,
        harga: b.harga,
        stok: b.stok,
        satuan: b.satuan));
  }

  @override
  Future<List<Barang>> semua() async => List.unmodifiable(data);

  @override
  Future<bool> ubah(Barang b) async {
    final i = data.indexWhere((x) => x.id == b.id);
    if (i == -1) return false;
    data[i] = b;
    return true;
  }

  @override
  Future<bool> hapus(int id) async {
    final ada = data.any((b) => b.id == id);
    data.removeWhere((b) => b.id == id);
    return ada;
  }
}

void main() {
  late TokoService service;
  final beras = Barang(nama: 'Beras', harga: 15000, stok: 10, satuan: 'kg');

  setUp(() => service = TokoService(FakeRepo()));

  test('total nilai stok = harga x stok', () async {
    await service.tambah(beras);
    await service.tambah(
        Barang(nama: 'Gula', harga: 18000, stok: 5, satuan: 'kg'));
    expect(await service.totalNilaiStok(), 240000);
  });

  test('harga nol ditolak', () {
    final salah = Barang(nama: 'Salah', harga: 0, stok: 1, satuan: 'kg');
    expect(cekBarang(salah), isNotNull);
  });

  test('ubah barang', () async {
    await service.tambah(beras);
    await service.ubah(
        Barang(id: 1, nama: 'Beras', harga: 16000, stok: 8, satuan: 'kg'));
    expect((await service.semua()).single.harga, 16000);
  });

  test('hapus barang berdasarkan ID', () async {
    await service.tambah(beras);
    await service.hapus(1);
    expect(await service.semua(), isEmpty);
  });
}