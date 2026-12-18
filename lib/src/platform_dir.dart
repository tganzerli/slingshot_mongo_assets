import 'package:code_assets/code_assets.dart';

/// The platforms with a pre-built `libnative_mongo`, as `native/<dir>/` names.
///
/// macOS on Intel has none: the driver ships no binary for it.
const supportedPlatformDirs = ['macos-arm64', 'linux-arm64', 'linux-x64'];

/// The `native/` subdirectory holding the pre-built library for a target, or
/// null when the target has none (macOS on Intel, mobile, Windows, other
/// architectures).
String? platformDir(OS os, Architecture arch) => switch ((os, arch)) {
  (OS.macOS, Architecture.arm64) => 'macos-arm64',
  (OS.linux, Architecture.arm64) => 'linux-arm64',
  (OS.linux, Architecture.x64) => 'linux-x64',
  _ => null,
};
