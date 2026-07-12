/*
    Nim  : 231351073
    Nama : Leonard Putra Sanjaya
*/

import 'package:flutter/material.dart';
import 'package:tugas_input/view_form.dart';

class Formulir extends StatefulWidget {
  const Formulir({super.key});
  
  @override
  State<StatefulWidget> createState() {
    return _Formulir();
  }
}

class _Formulir extends State<Formulir> {
  final TextEditingController _no = TextEditingController();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _pass = TextEditingController();
  
  String? _gender;
  bool _hobiBerenang = false;
  bool _hobiBersepeda = false;
  bool _hobiMembaca = false;

  @override
  void dispose() {
    _no.dispose();
    _name.dispose();
    _pass.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Input Widget"),
        backgroundColor: Colors.grey,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.blue.shade100,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 190, vertical: 10),
                  margin: const EdgeInsets.all(4),
                  child: const Text(
                    "Formulir",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 80,
                child: TextField(
                  controller: _no,
                  decoration: const InputDecoration(
                    labelText: "No",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _name,
                decoration: const InputDecoration(
                  labelText: "Nama lengkap",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _pass,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Gender :",
                style: TextStyle(fontSize: 16),
              ),
              RadioGroup<String>(
                groupValue: _gender,
                onChanged: (value) {
                  setState(() {
                    _gender = value;
                  });
                },
                child: Column(
                  children: [
                    Row(
                      children: [
                        Radio<String>(
                          value: "Laki-Laki",
                        ),
                        const Text("Laki-Laki"),
                      ],
                    ),
                    Row(
                      children: [
                        Radio<String>(
                          value: "Perempuan",
                        ),
                        const Text("Perempuan"),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Hobi :",
                style: TextStyle(fontSize: 16),
              ),
              Row(
                children: [
                  Checkbox(
                    value: _hobiBerenang,
                    onChanged: (value) {
                      setState(() {
                        _hobiBerenang = value ?? false;
                      });
                    },
                  ),
                  const Text("Berenang"),
                ],
              ),
              Row(
                children: [
                  Checkbox(
                    value: _hobiBersepeda,
                    onChanged: (value) {
                      setState(() {
                        _hobiBersepeda = value ?? false;
                      });
                    },
                  ),
                  const Text("Bersepeda"),
                ],
              ),
              Row(
                children: [
                  Checkbox(
                    value: _hobiMembaca,
                    onChanged: (value) {
                      setState(() {
                        _hobiMembaca = value ?? false;
                      });
                    },
                  ),
                  const Text("Membaca"),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _no.clear();
                        _name.clear();
                        _pass.clear();
                        _gender = null;
                        _hobiBerenang = false;
                        _hobiBersepeda = false;
                        _hobiMembaca = false;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      shape: const StadiumBorder(),
                    ),
                    child: const Text("Clear"),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: () {
                      if (_pass.text != 'john123') {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              content: SizedBox(
                                height: 100,
                                child: Column(
                                  children: [
                                    const Text(
                                      'Password salah'
                                    ),
                                    const SizedBox(
                                      height: 30,
                                    ),
                                    OutlinedButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('OK'),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ViewForm(
                              no: _no.text,
                              nama: _name.text,
                              password: _pass.text,
                              gender: _gender == "Laki-Laki" ? "L" : (_gender == "Perempuan" ? "P" : ""),
                              hobiBerenang: _hobiBerenang,
                              hobiBersepeda: _hobiBersepeda,
                              hobiMembaca: _hobiMembaca,
                            ),
                          ),
                        );
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      shape: const StadiumBorder(),
                    ),
                    child: const Text("Submit"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

