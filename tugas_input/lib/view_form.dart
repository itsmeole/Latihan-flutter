/*
    Nim  : 231351073
    Nama : Leonard Putra Sanjaya
*/

import 'package:flutter/material.dart';

class ViewForm extends StatelessWidget {
  final String no;
  final String nama;
  final String password;
  final String gender;
  final bool hobiBerenang;
  final bool hobiBersepeda;
  final bool hobiMembaca;

  const ViewForm({
    super.key,
    required this.no,
    required this.nama,
    required this.password,
    required this.gender,
    required this.hobiBerenang,
    required this.hobiBersepeda,
    required this.hobiMembaca,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tampil Data"),
        backgroundColor: Colors.green.shade200,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
              title: Text("No : $no", style: const TextStyle(fontSize: 16)),
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
              title: Text("Nama : $nama", style: const TextStyle(fontSize: 16)),
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
              title: Text("Password : $password", style: const TextStyle(fontSize: 16)),
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
              title: Text("Jenis Kelamin : $gender", style: const TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Hobi :", style: TextStyle(fontSize: 16)),
                    const SizedBox(height: 4),
                    if (hobiBerenang) const Text("Berenang", style: TextStyle(fontSize: 16)),
                    if (hobiBersepeda) const Text("Bersepeda", style: TextStyle(fontSize: 16)),
                    if (hobiMembaca) const Text("Membaca", style: TextStyle(fontSize: 16)),
                  ],
                ),
                const SizedBox(width: 80),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
