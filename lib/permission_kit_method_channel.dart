import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'permission_kit_platform_interface.dart';

/// An implementation of [PermissionKitPlatform] that uses method channels.
class MethodChannelPermissionKit extends PermissionKitPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('permission_kit');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }
}
