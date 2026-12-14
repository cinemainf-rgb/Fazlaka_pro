import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_bluetooth_serial_plus/flutter_bluetooth_serial_plus.dart';

class PrinterService {
  static final PrinterService _instance = PrinterService._internal();
  factory PrinterService() => _instance;
  PrinterService._internal();

  BluetoothConnection? _connection;
  bool get isConnected => _connection != null && _connection!.isConnected;

  final String printerName = 'RazyTech-5890IV';

  Future<bool> connect() async {
    try {
      if (isConnected) return true;

      final devices = await FlutterBluetoothSerial.instance.getBondedDevices();
      BluetoothDevice? printer;

      for (var d in devices) {
        if (d.name == printerName || (d.name ?? '').contains('RazyTech')) {
          printer = d;
          break;
        }
      }

      if (printer == null) return false;

      _connection = await BluetoothConnection.toAddress(printer.address);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> printText(String text) async {
    try {
      if (!isConnected) {
        final ok = await connect();
        if (!ok) return false;
      }
      _connection!.output.add(Uint8List.fromList([0x1B, 0x21, 0x10]));
      _connection!.output.add(utf8.encode(text + '\n\n\n'));
      await _connection!.output.allSent;
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> printCard(String number, String packageName, String price) async {
    final receipt = '''
FAZLAKA

$packageName
$price EGP

$number

شكرا لاستخدامك فازلكا
''';
    return printText(receipt);
  }

  Future<bool> printReceipt(String title, List<String> lines, String total) async {
    final buffer = StringBuffer();
    buffer.writeln('FAZLAKA');
    buffer.writeln('----------------');
    buffer.writeln(title);
    for (var l in lines) {
      buffer.writeln(l);
    }
    buffer.writeln('----------------');
    buffer.writeln('الاجمالي: $total');
    return printText(buffer.toString());
  }

  Future<void> disconnect() async {
    try {
      await _connection?.close();
      _connection = null;
    } catch (_) {}
  }
}
