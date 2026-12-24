# Changelog

## 0.1.0+2

**Upgrade together with `slingshot_mongo` 0.1.2**, which has security and memory fixes; see that package's changelog.

- Accepts `slingshot_mongo` up to 0.1.2. Same native library as 0.1.0; no change to the build hook.

## 0.1.0+1

- Depends on `slingshot_mongo`, only up to the version whose library this package carries. Keep the lower bound of this
  package above 0.1.0 in the app: release 0.1.0 has no such limit, and the solver can go back to it when the app asks
  for a newer driver.
- Same native library as 0.1.0; no change to the build hook.

## 0.1.0

- First release. A build hook that registers the pre-built `libnative_mongo`
  of `slingshot_mongo` 0.1.1 (ABI 1.2) as a code asset, so `dart build cli`
  bundles it in `bundle/lib/`. Linux (x64, arm64) and macOS (arm64); no
  binary for macOS on Intel, as in the driver.
