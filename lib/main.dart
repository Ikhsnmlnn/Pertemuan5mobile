import 'package:flutter/material.dart';
import 'package:navigat/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Menu Makanan',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> makanan = [
      {
        'nama': 'Torpedo Kambing',
        'gambar': 'assets/kambing.jpg',
        'harga': '45000'
      },
      {
        'nama': 'Bubur Memek Khas Aceh',
        'gambar': 'assets/bubur.jpg',
        'harga': '25000'
      },
      {
        'nama': 'Sate Padang',
        'gambar': 'assets/sate.jpeg',
        'harga': '55000'
      },
      {
        'nama': 'Seblak Pak Rusdi Ngawi',
        'gambar': 'assets/seblak.jpg',
        'harga': '65000'
      },
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 155, 198, 233),
      appBar: AppBar(
        title: const Text('Daftar Menu'),
        backgroundColor: const Color.fromARGB(255, 71, 156, 212),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: makanan.length,
        itemBuilder: (context, index) {
          final m = makanan[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: Image.asset(m['gambar']!, width: 60, fit: BoxFit.cover),
              title: Text(m['nama']!),
              subtitle: Text("Rp ${m['harga']}"),
              trailing: const Icon(Icons.arrow_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      nama: m['nama']!,
                      gambar: m['gambar']!,
                      harga: m['harga']!, 
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
