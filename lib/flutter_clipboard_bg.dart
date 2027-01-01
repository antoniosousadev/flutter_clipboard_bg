
import 'flutter_clipboard_bg_platform_interface.dart';

class FlutterClipboardBg {
  Future<String?> getPlatformVersion() {
    return FlutterClipboardBgPlatform.instance.getPlatformVersion();
  }
}
