# Changelog

## 0.1.0

- First release. A build hook that registers the pre-built `libnative_mongo`
  of `slingshot_mongo` 0.1.1 (ABI 1.2) as a code asset, so `dart build cli`
  bundles it in `bundle/lib/`. Linux (x64, arm64) and macOS (arm64); no
  binary for macOS on Intel, as in the driver.
