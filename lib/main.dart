import 'package:flutter/material.dart';

void main() {
  runApp(const ElektronikApp());
}

class ElektronikApp extends StatelessWidget {
  const ElektronikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigasi Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> produk = const [
    {
      "nama": "Samsung Galaxy S24",
      "harga": "Rp 13.500.000",
      "gambar":
          "https://images.unsplash.com/photo-1706372124839-f35d821ccd24?q=80&w=1170&auto=format&fit=crop",
      "deskripsi":
          "Samsung Galaxy S24 hadir dengan layar Dynamic AMOLED 2X, performa super cepat, dan kamera Nightography yang sangat tajam."
    },
    {
      "nama": "iPhone 15 Pro",
      "harga": "Rp 19.999.000",
      "gambar":
          "https://images.unsplash.com/photo-1710023038502-ba80a70a9f53?q=80&w=764&auto=format&fit=crop",
      "deskripsi":
          "iPhone 15 Pro dengan chip A17 Pro menawarkan performa terbaik di kelasnya. Bodi titanium membuatnya ringan namun kuat."
    },
    {
      "nama": "ASUS ROG Zephyrus",
      "harga": "Rp 24.000.000",
      "gambar":
          "https://images.unsplash.com/photo-1636211991297-6071abc2cec1?q=80&w=687&auto=format&fit=crop",
      "deskripsi":
          "Laptop gaming ASUS ROG Zephyrus hadir dengan GPU RTX dan prosesor Ryzen, cocok untuk gaming hardcore dan editing berat."
    },
    {
      "nama": "MacBook Air M3",
      "harga": "Rp 16.999.000",
      "gambar":
          "https://images.unsplash.com/photo-1621768071209-ef6298219a2d?q=80&w=686&auto=format&fit=crop",
      "deskripsi":
          "MacBook Air M3 adalah laptop tipis dan ringan dengan performa tinggi, baterai tahan lama, dan layar Liquid Retina yang memukau."
    },
    {
      "nama": "Xiaomi 14 Ultra",
      "harga": "Rp 15.500.000",
      "gambar":
          "https://images.unsplash.com/photo-1702451462735-3f0ba7679641?q=80&w=1074&auto=format&fit=crop",
      "deskripsi":
          "Xiaomi 14 Ultra menawarkan kamera Leica profesional dengan sensor besar. Cocok untuk fotografi serius."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Produk"),
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: produk.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final item = produk[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(
                    nama: item["nama"],
                    harga: item["harga"],
                    gambar: item["gambar"],
                    deskripsi: item["deskripsi"],
                  ),
                ),
              );
            },
            child: Card(
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(18),
                    ),
                    child: Image.network(
                      item["gambar"],
                      height: 190,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item["nama"],
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item["harga"],
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.blueAccent,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 18)
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String nama;
  final String harga;
  final String gambar;
  final String deskripsi;

  const DetailPage({
    super.key,
    required this.nama,
    required this.harga,
    required this.gambar,
    required this.deskripsi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(nama),
        elevation: 2,
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: nama,
              child: Image.network(
                gambar,
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // CARD DETAIL UTAMA
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black12.withOpacity(0.1),
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    harga,
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Deskripsi Produk",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    deskripsi,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Tombol beli
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Beli Sekarang",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
