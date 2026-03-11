import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'permission_kit_method_channel.dart';

abstract class PermissionKitPlatform extends PlatformInterface {
  /// Constructs a PermissionKitPlatform.
  PermissionKitPlatform() : super(token: _token);

  static final Object _token = Object();

  static PermissionKitPlatform _instance = MethodChannelPermissionKit();

  /// The default instance of [PermissionKitPlatform] to use.
  ///
  /// Defaults to [MethodChannelPermissionKit].
  static PermissionKitPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [PermissionKitPlatform] when
  /// they register themselves.
  static set instance(PermissionKitPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
