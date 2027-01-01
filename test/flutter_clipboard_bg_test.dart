import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clipboard_bg/flutter_clipboard_bg.dart';
import 'package:flutter_clipboard_bg/flutter_clipboard_bg_pigeon.dart';
import 'package:flutter_clipboard_bg/flutter_clipboard_bg_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterClipboardBgPlatform
    with MockPlatformInterfaceMixin
    implements FlutterClipboardBgPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final initialPlatform = FlutterClipboardBgPlatform.instance;

  test('PigeonFlutterClipboardBg is the default instance', () {
    expect(initialPlatform, isInstanceOf<PigeonFlutterClipboardBg>());
  });

  test('getPlatformVersion', () async {
    FlutterClipboardBg flutterClipboardBgPlugin = FlutterClipboardBg();
    MockFlutterClipboardBgPlatform fakePlatform = MockFlutterClipboardBgPlatform();
    FlutterClipboardBgPlatform.instance = fakePlatform;

    expect(await flutterClipboardBgPlugin.getPlatformVersion(), '42');
  });
}
