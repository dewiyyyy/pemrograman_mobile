import 'package:flutter/material.dart';
import 'detail_page.dart';

void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Dosen App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 19, 42, 170)),
        useMaterial3: true,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> dosenList = const [
    {
      "nama": "Wahyu Pratama, M.Kom",
      "jabatan": "Dosen Perangkat lunak",
      "foto":
          "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg",
      "email": "Pratama126@kampus.ac.id",
      "telepon": "0864738985990",
      "bio":
          "Dosen dengan pengalaman lebih dari 10 tahun di bidang pengembangan perangkat lunak dan kecerdasan buatan."
    },
    {
      "nama": "Luviani M.T",
      "jabatan": "Dosen Jaringan Komputer",
      "foto":
          "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg",
      "email": "Luviani@kampus.ac.id",
      "telepon": "08129965432",
      "bio":
          "Spesialis dalam bidang jaringan komputer, keamanan siber, dan komunikasi data."
    },
    {
      "nama": "Rehansyah, M.Kom",
      "jabatan": "Dosen Pemograman",
      "foto":
          "https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg",
      "email": "Rehan@kampus.ac.id",
      "telepon": "0889745634",
      "bio":
          "Ahli dalam desain dan optimasi Pemograman, serta pengajaran SQL dan sistem informasi."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Daftar Dosen"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: dosenList.length,
          itemBuilder: (context, index) {
            final dosen = dosenList[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(dosen: dosen),
                  ),
                );
              },
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        bottomLeft: Radius.circular(16),
                      ),
                      child: Image.network(
                        dosen["foto"]!,
                        height: 110,
                        width: 110,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dosen["nama"]!,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 19, 34, 118),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              dosen["jabatan"]!,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: const [
                                Icon(Icons.arrow_forward_ios_rounded,
                                    color: Color.fromARGB(255, 4, 39, 239), size: 16),
                                SizedBox(width: 4),
                                Text(
                                  "Lihat Profil",
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 226, 227, 233),
                                    fontWeight: FontWeight.w500,
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}