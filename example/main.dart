/// An app that ships with `dart build cli` and this companion.
///
/// In the app's `pubspec.yaml`:
///
///     dependencies:
///       slingshot_mongo: ^0.1.1
///       slingshot_mongo_assets: ^0.1.0
///
/// Put this file in the app's `bin/`, then build and run (MongoDB up at
/// 127.0.0.1:27017, or `SLINGSHOT_MONGO_URI` set):
///
///     dart build cli -o out
///     ./out/bundle/bin/main
///
/// No library copy and no `DART_DB_CONNECTOR_MONGO_NATIVE_LIB_PATH`: the build
/// hook of this package puts `libnative_mongo` in `out/bundle/lib/`, where the
/// driver finds it. The machine that runs the app still needs `libmongoc`.
library;

import 'dart:io';

import 'package:slingshot_mongo/slingshot_mongo.dart';

Future<void> main() async {
  final pool = MongoConnectionPool(
    MongoPoolConfig(
      uri:
          Platform.environment['SLINGSHOT_MONGO_URI'] ??
          'mongodb://root:123@127.0.0.1:27017/?authSource=admin',
      maxSize: 1,
    ),
  );
  await pool.start();
  try {
    await pool.withConnection((conn) async {
      final reply = await conn.collection('admin', 'unused').command({
        'ping': 1,
      });
      print('ping: ${reply.toMap()}');
    });
  } finally {
    await pool.close();
  }
}
