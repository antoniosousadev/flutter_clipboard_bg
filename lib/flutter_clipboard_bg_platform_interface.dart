import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_clipboard_bg_pigeon.dart';

abstract class FlutterClipboardBgPlatform extends PlatformInterface {
  /// Constructs a FlutterClipboardBgPlatform.
  FlutterClipboardBgPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterClipboardBgPlatform _instance = PigeonFlutterClipboardBg();

  /// The instance of [FlutterClipboardBgPlatform] to use.
  ///
  /// Defaults to [PigeonFlutterClipboardBg].
  static FlutterClipboardBgPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterClipboardBgPlatform] when
  /// they register themselves.
  static set instance(FlutterClipboardBgPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
