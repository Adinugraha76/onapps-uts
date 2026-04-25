import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final email =
        ModalRoute.of(context)!.settings.arguments as String? ?? 'User';

    // =========================
    // DATA BERITA (DUMMY)
    // =========================
    final List<Map<String, String>> news = [
      {
        'title': 'Teknologi AI Semakin Berkembang Pesat',
        'desc':
            'Perkembangan AI membantu berbagai sektor seperti kesehatan dan pendidikan.',
      },
      {
        'title': 'Flutter Jadi Pilihan Developer Mobile',
        'desc':
            'Framework Flutter semakin populer karena kemudahan dan performanya.',
      },
      {
        'title': 'Keamanan Data Menjadi Prioritas Utama',
        'desc':
            'Perusahaan kini fokus meningkatkan sistem keamanan untuk melindungi data pengguna.',
      },
      {
        'title': 'Startup Digital Indonesia Meningkat',
        'desc':
            'Banyak startup baru bermunculan dengan inovasi teknologi terbaru.',
      },
      {
        'title': 'E-Commerce Terus Tumbuh di Asia Tenggara',
        'desc':
            'Belanja online meningkat signifikan dalam beberapa tahun terakhir.',
      },
      {
        'title': 'Cloud Computing Semakin Banyak Digunakan',
        'desc':
            'Perusahaan beralih ke cloud untuk efisiensi dan skalabilitas sistem.',
      },
      {
        'title': 'Penggunaan Smartphone Meningkat Drastis',
        'desc':
            'Hampir semua aktivitas kini bisa dilakukan melalui smartphone.',
      },
      {
        'title': 'Game Mobile Menjadi Industri Besar',
        'desc':
            'Industri game mobile menghasilkan pendapatan besar setiap tahunnya.',
      },
      {
        'title': 'Belajar Online Jadi Tren Baru',
        'desc':
            'Platform e-learning semakin banyak digunakan oleh pelajar dan mahasiswa.',
      },
      {
        'title': 'Internet of Things (IoT) Semakin Meluas',
        'desc':
            'Perangkat pintar kini saling terhubung untuk memudahkan kehidupan sehari-hari.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('ONAPPS Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // =========================
            // HEADER USER
            // =========================
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(radius: 25, child: Icon(Icons.person)),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Selamat datang, $email',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 10),

            // =========================
            // LIST BERITA
            // =========================
            Expanded(
              child: ListView.builder(
                itemCount: news.length,
                itemBuilder: (context, index) {
                  var item = news[index];

                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 4,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Icon(Icons.article, color: Colors.white),
                      ),
                      title: Text(
                        item['title']!,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(item['desc']!),
                      trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
