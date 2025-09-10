import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'indenty_card_reader_method_channel.dart';

abstract class IndentyCardReaderPlatform extends PlatformInterface {
  /// Constructs a IndentyCardReaderPlatform.
  IndentyCardReaderPlatform() : super(token: _token);

  static final Object _token = Object();

  static IndentyCardReaderPlatform _instance = MethodChannelIndentyCardReader();

  /// The default instance of [IndentyCardReaderPlatform] to use.
  ///
  /// Defaults to [MethodChannelIndentyCardReader].
  static IndentyCardReaderPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [IndentyCardReaderPlatform] when
  /// they register themselves.
  static set instance(IndentyCardReaderPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
