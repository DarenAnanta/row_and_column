import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Row and Column',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Row & Column'),
          backgroundColor: Colors.amber,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  KotakCustom(
                    warnaKotak: Colors.blue,
                    teks: "Kotak 1",
                  ),
                  SizedBox(width: 20),
                  KotakCustom(
                    warnaKotak: Colors.green,
                    teks: "Kotak 2",
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  KotakCustom(
                    warnaKotak: Colors.orange,
                    teks: "Kotak 3",
                  ),
                  SizedBox(width: 20),
                  KotakCustom(
                    warnaKotak: Colors.purple,
                    teks: "Kotak 4",
                  ),
                ],
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.add),
          backgroundColor: Colors.amber,
        ),
      ),
    );
  }
}

// Widget custom dengan icon & teks di bawahnya
class KotakCustom extends StatelessWidget {
  final Color warnaKotak;
  final String teks;

  const KotakCustom({
    Key? key,
    required this.warnaKotak,
    required this.teks,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: warnaKotak,
            border: Border.all(color: Colors.black, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.favorite,
            color: Colors.red,
            size: 40,
          ),
        ),
        SizedBox(height: 8),
        Text(
          teks,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
