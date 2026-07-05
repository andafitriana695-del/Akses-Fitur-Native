import 'package:akses_native/models/contact.dart';
import 'package:flutter/material.dart';

class EntryForm extends StatefulWidget {
  final Contact contact;

  const EntryForm(this.contact, {super.key});

  @override
  State<EntryForm> createState() => _EntryFormState();
}

class _EntryFormState extends State<EntryForm> {
  Contact? _contact;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    _contact = widget.contact;

    if (_contact!.name != "") {
      _nameController.text = _contact!.name;
      _phoneController.text = _contact!.phone;
    }

    return Scaffold(
      appBar: AppBar(
        title: _contact!.name == ""
            ? const Text("Tambah Data")
            : const Text("Ubah Data"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Nama",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "No Handphone",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_contact!.name == "") {
                        _contact = Contact(
                          _nameController.text,
                          _phoneController.text,
                        );
                      } else {
                        _contact!.name = _nameController.text;
                        _contact!.phone = _phoneController.text;
                      }

                      Navigator.pop(context, _contact);
                    },
                    child: const Text("Simpan"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Batal"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
