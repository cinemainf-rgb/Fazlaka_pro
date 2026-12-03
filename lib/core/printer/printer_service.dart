import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

class PrinterService {
  static Future<List<Map<String, dynamic>>> getDevices() async {
    final paired = await PrintBluetoothThermal.pairedBluetooths;
    return paired.map((d) => {'name': d.name, 'id': d.macAdress}).toList();
  }

  static Future<bool> connect(String mac) async => await PrintBluetoothThermal.connect(macPrinterAddress: mac);
  static Future<bool> get isConnected async => await PrintBluetoothThermal.connectionStatus;
  static Future<bool> disconnect() async => await PrintBluetoothThermal.disconnect;

  static Future<bool> printReceipt({String? text, List<dynamic>? items, dynamic total}) async {
    if (!await isConnected) return false;
    String out;
    if (text != null) {
      out = text;
    } else if (items != null) {
      final buf = StringBuffer('FAZLAKA PRO\n----------------\n');
      for (final it in items) {
        try { buf.writeln('${(it as dynamic).name} x${(it as dynamic).qty} = ${(it as dynamic).price}'); } catch (_) { buf.writeln(it.toString()); }
      }
      buf.writeln('----------------\nTotal: $total EGP\n\n\n');
      out = buf.toString();
    } else { return false; }
    return await PrintBluetoothThermal.writeBytes(out.codeUnits);
  }

  static Future<bool> printVoucher({required String code, required dynamic price, required dynamic quota, required dynamic date}) async {
    final receipt = 'FAZLAKA PRO\n----------------\nCode: $code\nQuota: $quota\nPrice: $price EGP\nDate: $date\n----------------\n\n\n';
    return await printReceipt(text: receipt);
  }
}
