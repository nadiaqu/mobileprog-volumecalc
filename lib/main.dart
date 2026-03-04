import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const MaterialApp(
      home: KalkulatorVolume(),
    ));

class KalkulatorVolume extends StatefulWidget {
  const KalkulatorVolume({super.key});

  @override
  State<KalkulatorVolume> createState() => _KalkulatorVolumeState();
}

class _KalkulatorVolumeState extends State<KalkulatorVolume> {
  final controller1 = TextEditingController();
  final controller2 = TextEditingController();
  double hasil = 0;
  String bangunPilihan = 'Kubus';

  void hitungVolume() {
    double val1 = double.tryParse(controller1.text) ?? 0;
    double val2 = double.tryParse(controller2.text) ?? 0;

    setState(() {
      if (bangunPilihan == 'Kubus') {
        hasil = pow(val1, 3).toDouble();
      } else if (bangunPilihan == 'Tabung') {
        hasil = pi * pow(val1, 2) * val2;
      } else if (bangunPilihan == 'Bola') {
        hasil = (4 / 3) * pi * pow(val1, 3);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kalkulator Volume $bangunPilihan"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButton<String>(
              value: bangunPilihan,
              items: ['Kubus', 'Tabung', 'Bola'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (val) => setState(() => bangunPilihan = val!),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: controller1,
              decoration: InputDecoration(
                labelText: bangunPilihan == 'Kubus' ? "Sisi" : "Jari-jari (r)",
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            if (bangunPilihan == 'Tabung') ...[
              const SizedBox(height: 10),
              TextField(
                controller: controller2,
                decoration: const InputDecoration(
                  labelText: "Tinggi (t)",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: hitungVolume,
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
              child: const Text("Hitung Volume"),
            ),
            const SizedBox(height: 40),
            const Text("Hasil Perhitungan:"),
            Text(
              hasil.toStringAsFixed(2),
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}