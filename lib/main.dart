import 'package:flutter/material.dart';

int hitungFPB(int a, int b) {
  while (b != 0) {
    int sisa = a % b;
    a = b;
    b = sisa;
  }
  return a;
}

int hitungKPK(int a, int b) {
  return (a * b) ~/ hitungFPB(a, b);
}

List<List<int>> buatList2Dimensi() {
  List<List<int>> data = List.generate(4, (_) => <int>[]);

  for (int i = 0; i < 4; i++) {
    data[0].add(6 * (i + 1));
  }

  for (int i = 0; i < 5; i++) {
    data[1].add(3 + (i * 2));
  }

  for (int i = 0; i < 6; i++) {
    int n = 4 + i;
    data[2].add(n * n * n);
  }

  for (int i = 0; i < 7; i++) {
    data[3].add(3 + (i * 7));
  }

  return data;
}

void tampilkanList2Dimensi() {
  List<List<int>> data = buatList2Dimensi();

  print('Isi List:');
  for (List<int> baris in data) {
    print(baris.join(' '));
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas 7.1',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Tugas 7.1 Flutter'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late TextEditingController _bilangan1Controller;
  late TextEditingController _bilangan2Controller;
  
  int bilangan1 = 12;
  int bilangan2 = 8;

  @override
  void initState() {
    super.initState();
    _bilangan1Controller = TextEditingController(text: '12');
    _bilangan2Controller = TextEditingController(text: '8');
  }

  @override
  void dispose() {
    _bilangan1Controller.dispose();
    _bilangan2Controller.dispose();
    super.dispose();
  }

  void _hitungHasil() {
    setState(() {
      bilangan1 = int.tryParse(_bilangan1Controller.text) ?? 12;
      bilangan2 = int.tryParse(_bilangan2Controller.text) ?? 8;
    });
  }

  @override
  Widget build(BuildContext context) {
    int fpb = hitungFPB(bilangan1, bilangan2);
    int kpk = hitungKPK(bilangan1, bilangan2);
    List<List<int>> data = buatList2Dimensi();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: <Widget>[
          // Array 2D Section - PERTAMA
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Array 2 Dimensi',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(
                    data.length,
                    (rowIndex) {
                      final row = data[rowIndex];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6.0),
                        child: Container(
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            border: Border.all(color: Colors.blue[300]!),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Baris ${rowIndex + 1}: [${row.join(', ')}]',
                            style: const TextStyle(
                              fontSize: 14,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Input Section
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Input Bilangan',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _bilangan1Controller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Bilangan 1',
                      hintText: 'Masukkan bilangan pertama',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      prefixIcon: const Icon(Icons.numbers),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _bilangan2Controller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Bilangan 2',
                      hintText: 'Masukkan bilangan kedua',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      prefixIcon: const Icon(Icons.numbers),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _hitungHasil,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text(
                        'Hitung FPB & KPK',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // FPB dan KPK Section - KEDUA
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hasil FPB dan KPK',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bilangan 1: $bilangan1',
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          'Bilangan 2: $bilangan2',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.blue[300]!),
                    ),
                    child: Text(
                      'FPB ($bilangan1, $bilangan2) = $fpb',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.green[300]!),
                    ),
                    child: Text(
                      'KPK ($bilangan1, $bilangan2) = $kpk',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
