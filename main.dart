import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PAB App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4DA6FF)),
        useMaterial3: true,
        fontFamily: 'Serif',
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 2;

  final List<Widget> _pages = const [
    HomePage(),
    MoviePage(),
    ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: const Color(0xFF3399FF),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie_creation_outlined),
            label: 'Movie',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
        
          _ProfileHeader(),
          const SizedBox(height: 24),
          
          _ProfileInfoList(),
          const Spacer(),
          
          _ProfileFooterCurve(),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        ClipPath(
          clipper: _BottomCurveClipper(),
          child: Container(
            height: 200,
            width: double.infinity,
            color: const Color(0xFFCDE8FF),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Column(
                  children: [
                    Text(
                      'Profile',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -36,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFE8E8E8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Icon(
              Icons.person_outline,
              size: 44,
              color: Color(0xFF4DA6FF),
            ),
          ),
        ),
      ],
    );
  }
}

class _BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 20,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class _ProfileInfoList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const dividerColor = Color(0xFFE0E0E0);

    final items = [
      _InfoItem(
        icon: Icons.person_outline,
        text: 'Muhammad Alfian Febrianto',
        iconColor: const Color(0xFF4DA6FF),
      ),
      _InfoItem(
        icon: Icons.phone_outlined,
        text: '+62 895-4054-13786',
        iconColor: const Color(0xFF4DA6FF),
      ),
      _InfoItem(
        icon: null,
        text: 'alfianfebriantocr001@gmail.com',
        iconColor: const Color(0xFF4DA6FF),
      ),
      _InfoItem(
        icon: Icons.location_on_outlined,
        text: 'Surabaya',
        iconColor: const Color(0xFF4DA6FF),
      ),
      _InfoItem(
        icon: Icons.camera_alt_outlined,
        text: 'Alfian Febrianto',
        iconColor: const Color(0xFF4DA6FF),
        isInstagram: true,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 44, left: 0, right: 0),
      child: Column(
        children: List.generate(items.length, (index) {
          return Column(
            children: [
              Divider(color: dividerColor, height: 1, thickness: 1),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 36,
                      child: items[index].icon != null
                          ? items[index].isInstagram
                              ? _InstagramIcon()
                              : Icon(
                                  items[index].icon,
                                  color: items[index].iconColor,
                                  size: 24,
                                )
                          : const SizedBox(),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      items[index].text,
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black87,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
              ),
              if (index == items.length - 1)
                const Divider(
                  color: Color(0xFFE0E0E0),
                  height: 1,
                  thickness: 1,
                ),
            ],
          );
        }),
      ),
    );
  }
}

class _InfoItem {
  final IconData? icon;
  final String text;
  final Color iconColor;
  final bool isInstagram;

  const _InfoItem({
    required this.icon,
    required this.text,
    required this.iconColor,
    this.isInstagram = false,
  });
}

class _InstagramIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: const Color(0xFF4DA6FF), width: 2),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF4DA6FF), width: 1.5),
            ),
          ),
          Positioned(
            top: 3,
            right: 3,
            child: Container(
              width: 3,
              height: 3,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF4DA6FF),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileFooterCurve extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _TopCurveClipper(),
      child: Container(
        height: 80,
        width: double.infinity,
        color: const Color(0xFFCDE8FF),
      ),
    );
  }
}

class _TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, 40);
    path.quadraticBezierTo(size.width / 2, -20, size.width, 40);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text(
          'Home',
          style: TextStyle(fontSize: 24, color: Colors.black54),
        ),
      ),
    );
  }
}

class MoviePage extends StatelessWidget {
  const MoviePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text(
          'Movie',
          style: TextStyle(fontSize: 24, color: Colors.black54),
        ),
      ),
    );
  }
}
