import 'package:mysql1/mysql1.dart' as mysql;
import '../config/database_config.dart';

class DatabaseHandle {
  DatabaseHandle(this.connection);
  final mysql.MySqlConnection connection;
  Future<void> close() => connection.close();
}

Future<DatabaseHandle> openDatabase() async {
  final settings = mysql.ConnectionSettings(
    host: DatabaseConfig.host,
    port: DatabaseConfig.port,
    user: DatabaseConfig.user,
    password: DatabaseConfig.password,
    db: DatabaseConfig.database,
  );
  final conn = await mysql.MySqlConnection.connect(settings);
  await Future.delayed(Duration(milliseconds: 100));
  return DatabaseHandle(conn);
}