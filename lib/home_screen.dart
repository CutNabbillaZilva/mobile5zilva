import 'package:flutter/material.dart';
import 'package:tpertemuan5/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar produk
final List<Map<String, dynamic>> products = [
  {
    "title": "Smartphone Infinix Note 12",
    "image": "assets/images/Infinixnote12.webp",
    "description": 
        "Ponsel ini memiliki layar berukuran 6,7 inci beresolusi Full HD+ (1080 × 2400 piksel) yang menggunakan panel AMOLED sehingga menampilkan warna yang tajam dan kontras tinggi. Desainnya ramping dengan ketebalan sekitar 7,9 mm dan bobot 184 gram, menjadikannya nyaman digenggam meski berlayar lebar. Ditenagai chipset MediaTek Helio G88 atau G96 (tergantung varian), dipadukan dengan RAM hingga 8 GB dan penyimpanan internal 128 GB atau 256 GB yang masih dapat diperluas dengan microSD, Infinix Note 12 mampu memberikan performa yang cukup mumpuni untuk aktivitas multitasking dan gaming ringan hingga menengah. "
  },
  {
    "title": "Laptop HP",
    "image": "assets/images/LaptopHP.jpg",
    "description": 
        "Laptop HP umumnya dibekali prosesor Intel Core atau AMD Ryzen generasi terbaru, RAM mulai dari 8 GB hingga 32 GB, serta penyimpanan SSD berkecepatan tinggi yang mendukung kinerja cepat dan responsif. Layarnya hadir dalam berbagai ukuran mulai dari 13 hingga 17 inci, dengan resolusi HD, Full HD, hingga 4K yang menampilkan visual tajam dan jernih. "
  },
  {
    "title": "Smartphone Iphone 15 Pro Max",
    "image": "assets/images/Iphone15ProMax.jpg",
    "description": 
        " iPhone 15 Pro Max hadir sebagai flagship paling premium dari Apple di tahun 2023, menampilkan rangka bodi dari titanium berkualitas tinggi yang ringan namun tangguh, merupakan salah satu perangkat Pro-Max dengan bobot paling ringan di kelasnya. "
  },
  {
    "title": "Televisie LG",
    "image": "assets/images/TelevisiLG.jpg",
    "description": 
        "Televisie LG LG NanoCell AI NANO80 (2025) adalah smart TV kelas menengah ke atas dari LG yang mengintegrasikan teknologi panel NanoCell, resolusi 4K Ultra HD, sistem operasional webOS, dan fitur-AI untuk mendukung pengalaman menonton yang lebih immersive. "
  },
  {
    "title": "Kulkas Samsung",
    "image": "assets/images/KulkasSamsung.jpg",
    "description": 
        "Kulkas Samsung adalah pilihan yang sangat baik jika Anda ingin perangkat dengan kapasitas besar, teknologi pendinginan modern, desain premium, dan (untuk varian tertentu) fitur smart yang memudahkan kehidupan modern. "
  },
];


    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Produk Kami",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(products[index]["title"]),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      productTitle: products[index]["title"],
                      productImage: products[index]["image"],
                      productDescription: products[index]["description"],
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