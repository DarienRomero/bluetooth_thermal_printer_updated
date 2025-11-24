import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'bluetooth_thermal_printer_updated_platform_interface.dart';

/// An implementation of [BluetoothThermalPrinterUpdatedPlatform] that uses method channels.
class MethodChannelBluetoothThermalPrinterUpdated extends BluetoothThermalPrinterUpdatedPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('bluetooth_thermal_printer_updated');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
