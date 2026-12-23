# slingshot_mongo_assets

Opt-in companion of [`slingshot_mongo`](https://github.com/tganzerli/slingshot_mongo) that carries one thing: a build
hook that bundles the driver's pre-built native library, so an app built with `dart build cli` runs without copying
`libnative_mongo` by hand or setting `DART_DB_CONNECTOR_MONGO_NATIVE_LIB_PATH`.

```bash
dart pub add slingshot_mongo slingshot_mongo_assets
dart build cli -o out
./out/bundle/bin/<app>         # finds out/bundle/lib/libnative_mongo.*
```

There is nothing to import. The hook registers `native/<os>-<arch>/libnative_mongo.*` as a code asset, and the
`slingshot` library resolver looks in `bundle/lib/` right after the executable's own directory.

From the release after 0.1.0 on, this package accepts `slingshot_mongo` only up to the version whose library it carries.
Upgrade both at once, and raise their lower bounds:

```bash
dart pub upgrade --tighten slingshot_mongo slingshot_mongo_assets
```

Then check in `pubspec.yaml` that the lower bound of `slingshot_mongo_assets` is above 0.1.0. Release 0.1.0 has no such
limit: while the app still allows it, asking for a driver newer than the library of the latest companion makes the
solver pick that old release, which runs on its older library, possibly with no warning. With the bound above 0.1.0,
the solver reports the conflict instead.

## When not to add it

Any package with a build hook makes `dart compile exe` refuse to build the app:

```
'dart compile' does not support build hooks, use 'dart build' instead.
```

Apps compiled with `dart compile exe` should leave this package out. That is why the hook lives here and not in the
driver.

## Platforms

Linux on x64 and arm64, and macOS on arm64: the same matrix as the driver's pre-built binaries. On any other target
(macOS on Intel, iOS, Android, Windows) the hook adds no asset and the build goes on. On an Intel Mac, build the native
library as the `slingshot_mongo` README explains.

The library links dynamically against `libmongoc`, so the machine that runs the app still needs it: the Linux library
links `libmongoc` 1.x (`apt install libmongoc-1.0-0` on Ubuntu 24.04), the macOS library links 2.x
(`brew install mongo-c-driver`).

## Requirements

Dart 3.10 or later (build hooks), and `slingshot` 1.0.7 or later, whose resolver checks `bundle/lib/`. This package
depends on it, so the pub solver picks a release that has the step.

## License

MIT. See [LICENSE](LICENSE).
