import 'package:flutter/material.dart';

const String namaMahasiswa = 'Vincent Anindito Priyamboddo';
const String nimMahasiswa = '5053251033';
const String kelasMahasiswa = 'PPB M';
const String jurusan = 'Teknik Informatika';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const MainPage(),
    );
  }
}

class MenuData {
  final String title;
  final IconData icon;
  final Color color;
  final List<String> items;

  const MenuData({
    required this.title,
    required this.icon,
    required this.color,
    required this.items,
  });
}

const List<MenuData> menus = [
  MenuData(
    title: 'Flutter',
    icon: Icons.code,
    color: Colors.blue,
    items: [
      'Pengenalan Flutter dan Dart',
      'Widget dan Layout',
      'StatefulWidget dan setState()',
      'Navigasi antar halaman',
    ],
  ),
  MenuData(
    title: 'Courses',
    icon: Icons.school,
    color: Colors.orange,
    items: [
      'Pemrograman Perangkat Bergerak',
      'Perancangan Perangkat Lunak',
      'Pemrograman Web',
      'Basis Data',
    ],
  ),
  MenuData(
    title: 'Materials',
    icon: Icons.menu_book,
    color: Colors.green,
    items: [
      'Slide Pertemuan 11',
      'Slide Pertemuan 12',
      'Video Kuliah Flutter',
      'Modul Praktikum',
    ],
  ),
  MenuData(
    title: 'Assignments',
    icon: Icons.assignment,
    color: Colors.purple,
    items: [
      'Tugas 1 - Instalasi Flutter',
      'Tugas 2 - Student Dashboard',
      'Tugas 3 - Money Tracker',
    ],
  ),
  MenuData(
    title: 'Grades',
    icon: Icons.grade,
    color: Colors.red,
    items: [
      'Tugas 1: 90',
      'Tugas 2: 85',
      'Kuis: 88',
      'UTS: 80',
    ],
  ),
];

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  final List<String> titles = ['Student Dashboard', 'Courses', 'Profile'];

  final List<Widget> pages = const [
    HomePage(),
    CoursesPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[selectedIndex]),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Tidak ada notifikasi baru')),
              );
            },
          ),
        ],
      ),
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Courses'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int counter = 0;
  bool isFavorite = false;

  void tambah() {
    setState(() {
      counter++;
    });
  }

  void kurang() {
    if (counter > 0) {
      setState(() {
        counter--;
      });
    }
  }

  void reset() {
    setState(() {
      counter = 0;
    });
  }

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Hello, Student!',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const Text('Welcome to Mobile Programming'),
        const SizedBox(height: 16),
        profileCard(),
        const SizedBox(height: 16),
        counterCard(),
        const SizedBox(height: 16),
        const Text(
          'Learning Menu',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: menus.map((menu) => menuCard(menu)).toList(),
        ),
      ],
    );
  }

  Widget profileCard() {
    return Card(
      color: Colors.blue,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white,
              backgroundImage: AssetImage('assets/foto.jpg'),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    namaMahasiswa,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '$nimMahasiswa | $kelasMahasiswa',
                    style: TextStyle(color: Colors.white),
                  ),
                  Text(
                    jurusan,
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: toggleFavorite,
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red.shade200 : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget counterCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Interactive Counter',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              '$counter',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FilledButton(
                  onPressed: kurang,
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: tambah,
                  child: const Icon(Icons.add),
                ),
                const SizedBox(width: 12),
                FilledButton.tonal(
                  onPressed: reset,
                  child: const Icon(Icons.refresh),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget menuCard(MenuData menu) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(menu: menu)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: menu.color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(menu.icon, size: 36, color: menu.color),
            const SizedBox(height: 8),
            Text(
              menu.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final MenuData menu;

  const DetailPage({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(menu.title),
        backgroundColor: menu.color,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(child: Icon(menu.icon, size: 72, color: menu.color)),
          const SizedBox(height: 16),
          ...menu.items.map(
            (item) => Card(
              child: ListTile(
                leading: Icon(Icons.check_circle, color: menu.color),
                title: Text(item),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = [
      'Pemrograman Perangkat Bergerak',
      'Perancangan Perangkat Lunak',
      'Pemrograman Web',
      'Basis Data',
      'Struktur Data dan Algoritma',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: courses
          .map(
            (course) => Card(
              child: ListTile(
                leading: const Icon(Icons.book, color: Colors.blue),
                title: Text(course),
                trailing: const Icon(Icons.chevron_right),
              ),
            ),
          )
          .toList(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Center(
          child: CircleAvatar(
            radius: 50,
            backgroundColor: Colors.blue,
            backgroundImage: AssetImage('assets/foto.jpg'),
          ),
        ),
        const SizedBox(height: 16),
        const Center(
          child: Text(
            namaMahasiswa,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 24),
        const Card(
          child: ListTile(
            leading: Icon(Icons.badge),
            title: Text('NIM'),
            subtitle: Text(nimMahasiswa),
          ),
        ),
        const Card(
          child: ListTile(
            leading: Icon(Icons.class_),
            title: Text('Kelas'),
            subtitle: Text(kelasMahasiswa),
          ),
        ),
        const Card(
          child: ListTile(
            leading: Icon(Icons.school),
            title: Text('Jurusan'),
            subtitle: Text(jurusan),
          ),
        ),
      ],
    );
  }
}