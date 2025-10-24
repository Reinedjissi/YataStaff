import 'package:flutter/material.dart';
import 'package:yatastaff/presentation/home/pages/accueil_screen.dart';
import 'package:yatastaff/presentation/home/pages/conge_screen.dart';
import 'package:yatastaff/presentation/home/pages/presence_screen.dart';
import 'package:yatastaff/presentation/home/pages/planning_screen.dart';
import 'package:yatastaff/presentation/home/pages/profile_screen.dart'; // ✅ Import page Profil

/// Page principale avec BottomNavigationBar et IndexedStack
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // ✅ Liste fixe des pages
  final List<Widget> _pages = const [
    AccueilScreen(),
    PresenceScreen(),
    PlanningScreen(),
    CongesContent(),
    ProfilScreen(),
  ];

  /// ✅ Méthode publique pour changer de page depuis un autre widget
  void changeTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],

      // ✅ AppBar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        titleSpacing: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/yatastaff.png', height: 100, width: 100),
          ],
        ),
        centerTitle: false,
        actions: [
          // 🔔 Icône notification restaurée visuellement
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: Colors.black, size: 28),
                onPressed: () {
                  // TODO: Décommentez et implémentez la page notifications plus tard
                  // Navigator.push(context, MaterialPageRoute(builder: (_) => NotificationsScreen()));
                },
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                  constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                  child: const Center(
                    child: Text(
                      '1',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // 👤 Icône Profil → bascule sur l’onglet "Profil"
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.black, size: 28),
            onPressed: () {
              setState(() {
                _selectedIndex = 4; // ✅ Va directement à l’index du profil
              });
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      // ✅ IndexedStack pour garder toutes les pages en mémoire
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      // ✅ BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFFFA500),
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.access_time), label: 'Présences'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: 'Planning'),
          BottomNavigationBarItem(icon: Icon(Icons.event_note_outlined), label: 'Congés'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
