import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.grey[700],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.grey[700],
          titleTextStyle: const TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: const IconThemeData(color: Colors.black),
        ),
      ),
      home: const Kasir(),
    );
  }
}

class Kasir extends StatefulWidget {
  const Kasir({super.key});

  @override
  State<Kasir> createState() => _Akunkasir();
}

class _Akunkasir extends State<Kasir> {
  int jumlahOriginal = 0;
  int jumlahLemon = 0;

  final int hargaOriginal = 5000;
  final int hargaLemon = 10000;

  @override
  Widget build(BuildContext context) {
    int total = (jumlahOriginal * hargaOriginal) + (jumlahLemon * hargaLemon);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Kasir Es Teh",
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 10),
          const Text("Pilih Menu:",
              style: TextStyle(fontSize: 20, color: Colors.black)),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    jumlahOriginal++;
                  });
                },
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          color: Colors.grey[400],
                          child: const Center(
                            child: Text("Es Teh",
                                style: TextStyle(color: Colors.black)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text("Es Teh Original\nRp 5.000",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black)),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    jumlahLemon++;
                  });
                },
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          color: Colors.grey[400],
                          child: const Center(
                            child: Text("Es Teh",
                                style: TextStyle(color: Colors.black)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text("Es Teh Lemon\nRp 10.000",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black)),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    jumlahOriginal++;
                  });
                },
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          color: Colors.grey[400],
                          child: const Center(
                            child: Text("Es Teh",
                                style: TextStyle(color: Colors.black)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text("Es Teh Original\nRp 5.000",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black)),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    jumlahLemon++;
                  });
                },
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          color: Colors.grey[400],
                          child: const Center(
                            child: Text("Es Teh",
                                style: TextStyle(color: Colors.black)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text("Es Teh Lemon\nRp 10.000",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text("Jumlah Es Teh Original: ",
                      style: TextStyle(fontSize: 16, color: Colors.black)),
                  Text("$jumlahOriginal",
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black)),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Text("Jumlah Es Teh Lemon: ",
                      style: TextStyle(fontSize: 16, color: Colors.black)),
                  Text("$jumlahLemon",
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text("Total: Rp $total",
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black)),
        ],
      ),
    );
  }
}