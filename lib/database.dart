import 'package:sqflite/sqflite.dart';

late Database database;
List<Map> users = [];

Future<void> createDatabase() async {
  database = await openDatabase(
    'attendance.db',
    version: 1,
    onCreate: (database, version) {
      print('database created');
      database
          .execute(
              'CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT,  department_name TEXT, password TEXT)')
          .then((value) {
        print('table created');
      }).catchError((onError) {
        print('Error when creating table: ${onError.toString()}');
      });
    },
    onOpen: (database) {
      print('database opened');
    },
  );
}

Future<void> insertUser({
  required String name,
  required String department_name,
  required String password,
}) async {
  await database.transaction(
    (txn) async {
      await txn.rawInsert(
        'INSERT INTO users(name, department_name, password) VALUES(?, ?, ?)',
        [name, department_name, password],
      );
      getAllDatabase().then((onValue) {
        users = onValue;
      });
      print('user inserted');
    },
  ).catchError((onError) {
    print('Error when inserting user: ${onError.toString()}');
  });
}

Future<void> updateName({required String newName, required int id}) async {
  await database.rawUpdate(
    'UPDATE users SET name = ? WHERE id = ?',
    [newName, id],
  );
  print('update name');
}

Future<void> updateDepartment_name(
    {required String new_department_name, required int id}) async {
  await database.rawUpdate(
    'UPDATE users SET department_name = ? WHERE id = ?',
    [new_department_name, id],
  );
  print('update department_name');
}

Future<void> updatePassword(
    {required String newPassword, required int id}) async {
  await database.rawUpdate(
    'UPDATE users SET password = ? WHERE id = ?',
    [newPassword, id],
  );
  print('update password');
}

Future<String> getName(int id) async {
  List<Map> result =
      await database.rawQuery('SELECT name FROM users WHERE id = ?', [id]);
  if (result.isNotEmpty) {
    return result.first['name'] as String;
  } else {
    return 'No name';
  }
}

Future<String> get_department_name(int id) async {
  List<Map> result = await database
      .rawQuery('SELECT department_name FROM users WHERE id = ?', [id]);
  if (result.isNotEmpty) {
    return result.first['department_name'] as String;
  } else {
    return 'No department_name';
  }
}

Future<String> getPassword(int id) async {
  List<Map> result =
      await database.rawQuery('SELECT password FROM users WHERE id = ?', [id]);
  if (result.isNotEmpty) {
    return result.first['password'] as String;
  } else {
    return 'No password';
  }
}

Future<List<Map>> getAllDatabase() async {
  return await database.rawQuery('SELECT * FROM users');
}

Future<bool> hasExistingAccount() async {
  List<Map> result = await database.rawQuery('SELECT * FROM users');
  return result.isNotEmpty;
}
