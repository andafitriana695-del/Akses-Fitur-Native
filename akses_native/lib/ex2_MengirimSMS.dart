import 'package:flutter/material.dart';
import 'package:flutter_sms/flutter_sms.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Send SMS',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(title: 'Flutter Send SMS'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _numController = TextEditingController();
  final TextEditingController _msgController = TextEditingController();
  String _messageStatus = "";

  void _sendSMS(List<String> numbers, String message) async {
    try {
      String _result = await sendSMS(message: message, recipients: numbers);
      setState(() => _messageStatus = _result);
    } catch (error) {
      setState(() => _messageStatus = error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo kirim SMS'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              TextField(
                controller: _numController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  hintText: 'Masukan nomor handphone',
                ),
              ),
              Container(height: 30.0),
              TextField(
                controller: _msgController,
                maxLines: 5,
                decoration: const InputDecoration(hintText: 'Pesan SMS'),
              ),
              Container(height: 30.0),
              Text(_messageStatus),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        tooltip: 'Kirim SMS',
        onPressed: () {
          List<String> numbers = [_numController.text];
          _sendSMS(numbers, _msgController.text);
        },
        child: const Icon(Icons.sms),
      ),
    );
  }
}
