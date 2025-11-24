
import 'bluetooth_thermal_printer_updated_platform_interface.dart';

class BluetoothThermalPrinterUpdated {
  Future<String?> getPlatformVersion() {
    return BluetoothThermalPrinterUpdatedPlatform.instance.getPlatformVersion();
  }
}
