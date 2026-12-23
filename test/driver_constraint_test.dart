import 'dart:io';
import 'dart:isolate';

import 'package:test/test.dart';

File _pubspecOf(String package) => File.fromUri(
  Isolate.resolvePackageUriSync(
    Uri.parse('package:$package/'),
  )!.resolve('../pubspec.yaml'),
);

void main() {
  // A looser upper bound would let the solver pair this package's library with
  // a newer driver, silently when the ABI is the same.
  test('stops right after the driver release whose library it carries', () {
    final driver = RegExp(
      r'^version: (\d+)\.(\d+)\.(\d+)',
      multiLine: true,
    ).firstMatch(_pubspecOf('slingshot_mongo').readAsStringSync())!;
    final next = '${driver[1]}.${driver[2]}.${int.parse(driver[3]!) + 1}';
    expect(
      _pubspecOf('slingshot_mongo_assets').readAsStringSync(),
      matches(
        RegExp("\n  slingshot_mongo: '>=[\\d.]+ <${RegExp.escape(next)}'\n"),
      ),
    );
  });
}
