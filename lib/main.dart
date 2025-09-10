import 'package:flutter/material.dart';
import 'package:nfc_manager/nfc_manager.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NFC Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: NfcExample(),
    );
  }
}

class NfcExample extends StatefulWidget {
  const NfcExample({super.key});

  @override
  State createState() => _NfcExampleState();
}

class _NfcExampleState extends State<NfcExample> {
  String _nfcData = 'Scan an NFC tag or card!';

  @override
  void initState() {
    super.initState();
    // NfcManager.instance.start();
  }

  @override
  void dispose() {
    super.dispose();
    NfcManager.instance.stopSession();
  }

  // Start NFC Session with startSession()
  Future<void> _startNfcScan() async {
    try {
      // Start the NFC session with proper polling options
      await NfcManager.instance.startSession(
        pollingOptions: {
          NfcPollingOption.iso14443, // NFC-A/B (ISO14443)
          NfcPollingOption.iso15693, // ISO15693 tags
        },
        onDiscovered: (NfcTag tag) async {
          // Handle the tag when discovered
          setState(() {
            _nfcData = tag.data.toString(); // Display the tag's data
            debugPrint("Tag discovered: $tag");
          });

          // Stop session after tag discovery (optional, can keep it open for multiple reads)
          await NfcManager.instance.stopSession();
        },
      );
    } catch (e) {
      setState(() {
        _nfcData = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('NFC Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _nfcData,
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _startNfcScan,
              child: Text('Start NFC Scan'),
            ),
          ],
        ),
      ),
    );
  }
}
