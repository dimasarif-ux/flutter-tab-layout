import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pertemuan_10/auth/auth_page.dart';

// Warna custom untuk tema musik
const Color primaryGreen = Color(0xFF27AE60);
const Color lightGreen = Color(0xFF2ECC71);
const Color darkGreen = Color(0xFF229954);
const Color white = Colors.white;
const Color greyText = Color(0xFF7F8C8D);

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [primaryGreen, lightGreen],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            // App Bar dengan Profile
            SliverAppBar(
              expandedHeight: 250.0,
              floating: false,
              pinned: true,
              backgroundColor: primaryGreen,
              elevation: 0,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [darkGreen, primaryGreen],
                    ),
                  ),
                  child: SafeArea(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Profile Picture
                        Container(
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: white, width: 3),
                          ),
                          child: CircleAvatar(
                            radius: 50,
                            backgroundColor: white,
                            child: Icon(
                              Icons.music_note_rounded,
                              size: 50,
                              color: primaryGreen,
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        
                        // User Name
                        Text(
                          'Selamat Datang, ${user?.displayName ?? "User"}!',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 5),
                        
                        // User Email
                        Text(
                          user?.email ?? "No Email",
                          style: TextStyle(
                            fontSize: 14,
                            color: white.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () async {
                    await FirebaseAuth.instance.signOut();
                    if (context.mounted) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const AuthPage()),
                      );
                    }
                  },
                  icon: Icon(Icons.logout_rounded, color: white),
                  tooltip: 'Logout',
                ),
              ],
            ),
            
            // Dashboard Menu
            SliverPadding(
              padding: EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Menu Title
                  Text(
                    'Menu Utama',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: white,
                    ),
                  ),
                  SizedBox(height: 15),
                  
                  // Menu Grid
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    children: [
                      _buildMenuCard(
                        icon: Icons.music_note_rounded,
                        title: 'Lagu Saya',
                        subtitle: 'Koleksi musik Anda',
                        color: Color(0xFF3498DB),
                      ),
                      _buildMenuCard(
                        icon: Icons.favorite_rounded,
                        title: 'Favorit',
                        subtitle: 'Lagu yang disukai',
                        color: Color(0xFFE74C3C),
                      ),
                      _buildMenuCard(
                        icon: Icons.shopping_bag_rounded,
                        title: 'Pembelian',
                        subtitle: 'Riwayat pembelian',
                        color: Color(0xFF9B59B6),
                      ),
                      _buildMenuCard(
                        icon: Icons.person_rounded,
                        title: 'Profil',
                        subtitle: 'Edit profil Anda',
                        color: Color(0xFFF39C12),
                      ),
                      _buildMenuCard(
                        icon: Icons.settings_rounded,
                        title: 'Pengaturan',
                        subtitle: 'Atur aplikasi',
                        color: Color(0xFF16A085),
                      ),
                      _buildMenuCard(
                        icon: Icons.info_rounded,
                        title: 'Tentang',
                        subtitle: 'Info aplikasi',
                        color: Color(0xFF34495E),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 30),
                  
                  // Status Card
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          color: primaryGreen,
                          size: 50,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Anda Berhasil Login!',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: primaryGreen,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Selamat berbelanja musik favorit Anda',
                          style: TextStyle(
                            fontSize: 14,
                            color: greyText,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 20),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk Menu Card
  static Widget _buildMenuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // TODO: Handle menu tap
          },
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: EdgeInsets.all(15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 32,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    color: greyText,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
