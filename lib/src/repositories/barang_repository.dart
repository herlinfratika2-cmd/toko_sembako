import 'package:mysql1/mysql1.dart';
import '../models/barang.dart';

abstract interface class BarangRepository {
  Future<void> tambah(Barang barang);
  Future<List<Barang>> semua();
  Future<bool> ubah(Barang barang);
  Future<bool> hapus(int id);
}

class MySqlBarangRepository implements BarangRepository {
  MySqlBarangRepository(this.connection);
  final MySqlConnection connection;

  @override
  Future<void> tambah(Barang b) async {
    await connection.query(
      'INSERT INTO barang (nama, harga, stok, satuan) VALUES (?, ?, ?, ?)',
      [b.nama, b.harga, b.stok, b.satuan],
    );
  }

  @override
  Future<List<Barang>> semua() async {
    final rows = await connection.query(
      'SELECT id, nama, harga, stok, satuan FROM barang ORDER BY id',
    );
    return rows.map((r) => Barang.fromRow(r.toList())).toList();
  }

  @override
  Future<bool> ubah(Barang b) async {
    final hasil = await connection.query(
      'UPDATE barang SET nama=?, harga=?, stok=?, satuan=? WHERE id=?',
      [b.nama, b.harga, b.stok, b.satuan, b.id],
    );
    return hasil.affectedRows > 0;
  }

  @override
  Future<bool> hapus(int id) async {
    final hasil =
        await connection.query('DELETE FROM barang WHERE id=?', [id]);
    return hasil.affectedRows > 0;
  }
}