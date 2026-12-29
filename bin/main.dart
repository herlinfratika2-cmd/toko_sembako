import 'dart:io';
import 'package:intl/intl.dart';
import 'package:toko_sembako/src/database/mysql_connection.dart';
import 'package:toko_sembako/src/models/barang.dart';
import 'package:toko_sembako/src/repositories/barang_repository.dart';
import 'package:toko_sembako/src/services/toko_service.dart';

final uang =
    NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

String input(String teks) {
  stdout.write(teks);
  return stdin.readLineSync()?.trim() ?? '';
}

Barang isiBarang([int? id]) => Barang(
      id: id,
      nama: input('Nama   : '),
      harga: int.tryParse(input('Harga  : ')) ?? -1,
      stok: int.tryParse(input('Stok   : ')) ?? -1,
      satuan: input('Satuan : '),
    );

Future<void> tampilkan(TokoService toko) async {
  final data = await toko.semua();
  if (data.isEmpty) {
    print('Belum ada barang.');
    return;
  }
  for (final b in data) {
    print('#${b.id} | ${b.nama} | ${uang.format(b.harga)} | '
        '${b.stok} ${b.satuan}');
  }
}

Future<void> main() async {
  DatabaseHandle? db;
  try {
    print('Menghubungkan ke MySQL...');
    db = await openDatabase();
    final toko = TokoService(MySqlBarangRepository(db.connection));
    print('Koneksi berhasil.');

    var aktif = true;
    while (aktif) {
      print('\n=== APLIKASI TOKO SEMBAKO ===');
      print('1. Tambah barang\n2. Tampilkan barang\n3. Ubah barang');
      print('4. Ringkasan\n5. Hapus barang\n0. Keluar');
      final pilih = input('Pilih menu: ');
      try {
        if (pilih == '1' || pilih == '3') {
          int? id;
          if (pilih == '3') {
            await tampilkan(toko);
            id = int.tryParse(input('ID yang diubah: '));
            if (id == null) {
              print('ID tidak valid.');
              continue;
            }
          }
          final b = isiBarang(id);
          final salah = cekBarang(b);
          if (salah != null) {
            print(salah);
          } else if (pilih == '1') {
            await toko.tambah(b);
            print('Barang tersimpan di MySQL.');
          } else {
            print(await toko.ubah(b)
                ? 'Barang diubah.'
                : 'Tidak ada yang berubah.');
          }
        } else if (pilih == '2') {
          await tampilkan(toko);
        } else if (pilih == '4') {
          final data = await toko.semua();
          print('Jumlah jenis barang : ${data.length}');
          print('Total nilai stok    : '
              '${uang.format(await toko.totalNilaiStok())}');
        } else if (pilih == '5') {
          await tampilkan(toko);
          final id = int.tryParse(input('ID yang dihapus: '));
          if (id == null) {
            print('ID tidak valid.');
          } else {
            print(await toko.hapus(id)
                ? 'Barang dihapus.'
                : 'ID tidak ditemukan.');
          }
        } else if (pilih == '0') {
          aktif = false;
        } else {
          print('Menu tidak tersedia.');
        }
      } catch (e) {
        print('Kesalahan saat memproses menu: $e');
      }
    }
  } catch (e) {
    print('Gagal terhubung ke MySQL: $e');
  } finally {
    await db?.close();
    print('Koneksi ditutup.');
  }
}