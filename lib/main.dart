import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flash News',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    BerandaPage(),
    DaftarAnggotaPage(),
    VideoPage(),
    MakananPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.network(
            "https://lms.teknikunsur.net/pluginfile.php/1/theme_moove/logo/1681706361/icon_B_bg.jpg",
            errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
          ),
        ),
        title: Text('Program Mobile Flutter UI'),
      ),
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Daftar Anggota',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: 'Video',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fastfood),
            label: 'Makanan',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: _onItemTapped,
      ),
    );
  }
}

class BerandaPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: const [
        ListTile(
          title: Text(
            'Deskripsi Program',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            'Sebagai Program Contoh Untuk Kelompok Dengan Judul X',
            style: TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }
}

class DaftarAnggotaPage extends StatelessWidget {
  final List<Map<String, String>> anggota = [
    {
      'nama': 'Anggota 1',
      'npm': '12345678',
      'kelas': 'IF A',
      'gambar': 'assets/images/anggota1.jpg',
    },
    {
      'nama': 'Anggota 2',
      'npm': '87654321',
      'kelas': 'IF B',
      'gambar': 'assets/images/anggota2.jpg',
    },
    {
      'nama': 'Anggota 3',
      'npm': '11223344',
      'kelas': 'IF C',
      'gambar': 'assets/images/anggota3.jpg',
    },
    {
      'nama': 'Anggota 4',
      'npm': '44332211',
      'kelas': 'IF D',
      'gambar': 'assets/images/anggota4.jpg',
    },
    {
      'nama': 'Anggota 5',
      'npm': '55667788',
      'kelas': 'IF E',
      'gambar': 'assets/images/anggota5.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: anggota.length,
      itemBuilder: (context, index) {
        final item = anggota[index];
        return Card(
          margin: EdgeInsets.all(10),
          child: ListTile(
            leading: Image.asset(item['gambar']!, width: 50, height: 50),
            title: Text(item['nama']!),
            subtitle: Text('NPM: ${item['npm']}\nKelas: ${item['kelas']}'),
          ),
        );
      },
    );
  }
}

class VideoPage extends StatefulWidget {
  @override
  _VideoPageState createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  final List<String> videoUrls = [
    'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
    'https://www.youtube.com/watch?v=oHg5SJYRHA0',
    'https://www.youtube.com/watch?v=9bZkp7q19f0',
    'https://www.youtube.com/watch?v=J---aiyznGQ',
    'https://www.youtube.com/watch?v=kJQP7kiw5Fk',
    'https://www.youtube.com/watch?v=ZZ5LpwO-An4',
    'https://www.youtube.com/watch?v=y6120QOlsfU',
    'https://www.youtube.com/watch?v=2xx_2XNxxfA',
    'https://www.youtube.com/watch?v=8SbUC-UaAxE',
  ];

  String getVideoId(String url) => YoutubePlayer.convertUrlToId(url)!;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: videoUrls.length,
      itemBuilder: (context, index) {
        final videoId = getVideoId(videoUrls[index]);
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => VideoPlayerPage(videoId: videoId),
              ),
            );
          },
          child: Column(
            children: [
              Expanded(
                child: Image.network(
                  'https://img.youtube.com/vi/$videoId/0.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 4),
              Text('Video ${index + 1}'),
            ],
          ),
        );
      },
    );
  }
}

class VideoPlayerPage extends StatefulWidget {
  final String videoId;
  const VideoPlayerPage({required this.videoId});

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(autoPlay: true, mute: false),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Putar Video')),
      body: YoutubePlayer(
        controller: _controller,
        showVideoProgressIndicator: true,
      ),
    );
  }
}

class MakananPage extends StatelessWidget {
  final List<String> makanan = [
    'Nasi Goreng',
    'Ayam Bakar',
    'Sate Ayam',
    'Rendang',
    'Gado-Gado',
    'Bakso',
    'Mie Goreng',
    'Soto Ayam',
    'Nasi Padang',
    'Capcay',
    'Pizza',
    'Burger',
    'Spaghetti',
    'Sushi',
    'Dim Sum',
    'Kebab',
    'Tacos',
    'Pasta',
    'Salad',
    'Ice Cream',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: makanan.length,
      itemBuilder: (context, index) {
        return ListTile(title: Text(makanan[index]));
      },
    );
  }
}
