import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'bluetooth_thermal_printer_updated_method_channel.dart';

abstract class BluetoothThermalPrinterUpdatedPlatform extends PlatformInterface {
  /// Constructs a BluetoothThermalPrinterUpdatedPlatform.
  BluetoothThermalPrinterUpdatedPlatform() : super(token: _token);

  static final Object _token = Object();

  static BluetoothThermalPrinterUpdatedPlatform _instance = MethodChannelBluetoothThermalPrinterUpdated();

  /// The default instance of [BluetoothThermalPrinterUpdatedPlatform] to use.
  ///
  /// Defaults to [MethodChannelBluetoothThermalPrinterUpdated].
  static BluetoothThermalPrinterUpdatedPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [BluetoothThermalPrinterUpdatedPlatform] when
  /// they register themselves.
  static set instance(BluetoothThermalPrinterUpdatedPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
