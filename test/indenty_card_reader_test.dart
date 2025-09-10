import 'package:flutter_test/flutter_test.dart';
import 'package:indenty_card_reader/indenty_card_reader.dart';
import 'package:indenty_card_reader/indenty_card_reader_platform_interface.dart';
import 'package:indenty_card_reader/indenty_card_reader_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockIndentyCardReaderPlatform
    with MockPlatformInterfaceMixin
    implements IndentyCardReaderPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final IndentyCardReaderPlatform initialPlatform = IndentyCardReaderPlatform.instance;

  test('$MethodChannelIndentyCardReader is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelIndentyCardReader>());
  });

  test('getPlatformVersion', () async {
    IndentyCardReader indentyCardReaderPlugin = IndentyCardReader();
    MockIndentyCardReaderPlatform fakePlatform = MockIndentyCardReaderPlatform();
    IndentyCardReaderPlatform.instance = fakePlatform;

    expect(await indentyCardReaderPlugin.getPlatformVersion(), '42');
  });
}
