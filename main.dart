import 'package:flutter/material.dart';

void main() {
  runApp(const AndroidJourneyApp());
}

class AndroidJourneyApp extends StatelessWidget {
  const AndroidJourneyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Android Learning Journey',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
        // Perbaikan: Menggunakan CardThemeData bukan CardTheme
        cardTheme: const CardThemeData(
          elevation: 0,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    const MeetingsPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Materi',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_circle_outlined),
            selectedIcon: Icon(Icons.account_circle_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// --- DATA MODEL ---
class Meeting {
  final String title;
  final String subtitle;
  final List<String> details;
  final IconData icon;
  final Color accentColor;

  Meeting(this.title, this.subtitle, this.details, this.icon, this.accentColor);
}

// --- MEETINGS PAGE ---
class MeetingsPage extends StatelessWidget {
  const MeetingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Meeting> meetings = [
      Meeting(
        "Dasar-Dasar Android",
        "Evolusi & Arsitektur Sistem",
        [
          "📌 Sejarah: Dimulai dari Android Inc (2003) hingga akuisisi Google (2005).",
          "🏗️ Arsitektur: Memahami Linux Kernel, HAL, Native Libraries, hingga Application Framework.",
          "🧩 Komponen Utama: Activity (UI), Service (Background), Broadcast Receiver, & Content Provider.",
          "🚀 Ekosistem: Sifat Open Source yang memungkinkan kustomisasi luas oleh manufaktur."
        ],
        Icons.auto_awesome_motion,
        Colors.blue,
      ),
      Meeting(
        "Interaksi UI & Widget",
        "Membangun Layout Responsif",
        [
          "🔘 Basic Widgets: Penggunaan Button, TextView, dan EditText secara efektif.",
          "🛠️ Input Controls: Mengelola Checkbox, RadioButtons, dan Switches untuk input user.",
          "📅 Pickers: Implementasi DatePicker dan TimePicker yang modern.",
          "🔍 Specialized Views: SearchViews dan AutoCompleteTextView untuk UX lebih baik."
        ],
        Icons.ads_click, // Perbaikan: AdsClick -> ads_click
        Colors.orange,
      ),
      Meeting(
        "Navigasi: Activity & Intent",
        "Alur Perpindahan Antar Layar",
        [
          "🔄 Life Cycle: Memahami onCreate, onStart, onResume hingga onDestroy.",
          "➡️ Explicit Intent: Navigasi antar halaman internal aplikasi secara langsung.",
          "🔗 Implicit Intent: Memanfaatkan aplikasi pihak ketiga (Map, Telepon, Browser).",
          "📦 Data Passing: Mengirim data antar Activity menggunakan Extras/Bundle."
        ],
        Icons.alt_route_rounded, // Perbaikan: AltRoute_rounded -> alt_route_rounded
        Colors.purple,
      ),
      Meeting(
        "Feedback & Dialog",
        "Komunikasi Aplikasi ke Pengguna",
        [
          "💬 Toasts: Notifikasi ringan untuk informasi sekilas.",
          "⚠️ Alert Dialog: Konfirmasi krusial atau input tambahan dari pengguna.",
          "🎨 Custom Dialog: Membuat layout pop-up sendiri agar sesuai branding.",
          "⏳ Progress: Memberi indikasi loading agar user tidak bingung."
        ],
        Icons.chat_bubble_outline_rounded,
        Colors.red,
      ),
      Meeting(
        "Dynamic List: ListView",
        "Optimasi Tampilan Data Besar",
        [
          "📋 ListView: Menampilkan kumpulan data dalam satu kolom yang bisa di-scroll.",
          "🔌 Adapter: 'Jembatan' antara data (Array/List) dengan View.",
          "⚡ Performance: Pentingnya konsep ViewHolder agar scroll tetap mulus.",
          "🖱️ Click Events: Menangani interaksi saat salah satu item list diklik."
        ],
        Icons.format_list_bulleted_rounded,
        Colors.green,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Learning Journey', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: meetings.length,
        itemBuilder: (context, index) {
          final m = meetings[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              leading: Hero(
                tag: m.title,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    // Perbaikan: withOpacity -> withValues
                    color: m.accentColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(m.icon, color: m.accentColor, size: 28),
                ),
              ),
              title: Text(m.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(m.subtitle, style: TextStyle(color: Colors.grey.shade600)),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DetailPage(meeting: m)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// --- DETAIL PAGE ---
class DetailPage extends StatelessWidget {
  final Meeting meeting;
  const DetailPage({super.key, required this.meeting});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Materi'),
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Hero(
            tag: meeting.title,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                // Perbaikan: withOpacity -> withValues
                color: meeting.accentColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(meeting.icon, size: 60, color: meeting.accentColor),
            ),
          ),
          const SizedBox(height: 20),
          Text(meeting.title, 
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(meeting.subtitle, 
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: ListView(
                children: meeting.details.map((d) => Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(d, style: const TextStyle(fontSize: 15, height: 1.5)),
                  ),
                )).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- PROFILE PAGE ---
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal.shade400, Colors.teal.shade700],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage('https://ui-avatars.com/api/?name=Maikel+Persija&background=random'),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text('Maikel Persija', 
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                  Text('Native Android & Flutter Developer', 
                    style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Informasi Kontak", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  _buildInfoTile(Icons.email_outlined, "Email", "maikel@2212"),
                  _buildInfoTile(Icons.school_outlined, "Institusi", "Universitas pamulang"),
                  _buildInfoTile(Icons.location_on_outlined, "Lokasi", "Jakarta, Indonesia"),
                  const SizedBox(height: 25),
                  const Text("Skill Set", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: const [
                      Chip(label: Text("Kotlin")),
                      Chip(label: Text("Flutter")),
                      Chip(label: Text("Firebase")),
                      Chip(label: Text("Jetpack Compose")),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String title, String value) {
    return Card(
      color: Colors.grey.shade50,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.teal),
        title: Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        subtitle: Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      ),
    );
  }
}