import 'package:flutter/foundation.dart';

import 'flutter_clipboard_bg_platform_interface.dart';
import 'src/messages.g.dart';

/// An implementation of [FlutterClipboardBgPlatform] that uses Pigeon, for
/// non-web platforms.
class PigeonFlutterClipboardBg extends FlutterClipboardBgPlatform {
  /// Creates a new plugin implementation instance.
  PigeonFlutterClipboardBg({@visibleForTesting FlutterClipboardBgPluginApi? api})
    : _hostApi = api ?? FlutterClipboardBgPluginApi();

  final FlutterClipboardBgPluginApi _hostApi;

  @override
  Future<String?> getPlatformVersion() async {
    return _hostApi.getPlatformVersion();
  }
}
