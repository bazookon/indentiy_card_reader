import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'indenty_card_reader_platform_interface.dart';

/// An implementation of [IndentyCardReaderPlatform] that uses method channels.
class MethodChannelIndentyCardReader extends IndentyCardReaderPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('indenty_card_reader');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
