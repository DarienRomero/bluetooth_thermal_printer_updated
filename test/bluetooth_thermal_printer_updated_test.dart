import 'package:flutter_test/flutter_test.dart';
import 'package:bluetooth_thermal_printer_updated/bluetooth_thermal_printer_updated.dart';
import 'package:bluetooth_thermal_printer_updated/bluetooth_thermal_printer_updated_platform_interface.dart';
import 'package:bluetooth_thermal_printer_updated/bluetooth_thermal_printer_updated_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockBluetoothThermalPrinterUpdatedPlatform
    with MockPlatformInterfaceMixin
    implements BluetoothThermalPrinterUpdatedPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final BluetoothThermalPrinterUpdatedPlatform initialPlatform = BluetoothThermalPrinterUpdatedPlatform.instance;

  test('$MethodChannelBluetoothThermalPrinterUpdated is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelBluetoothThermalPrinterUpdated>());
  });

  test('getPlatformVersion', () async {
    BluetoothThermalPrinterUpdated bluetoothThermalPrinterUpdatedPlugin = BluetoothThermalPrinterUpdated();
    MockBluetoothThermalPrinterUpdatedPlatform fakePlatform = MockBluetoothThermalPrinterUpdatedPlatform();
    BluetoothThermalPrinterUpdatedPlatform.instance = fakePlatform;

    expect(await bluetoothThermalPrinterUpdatedPlugin.getPlatformVersion(), '42');
  });
}
