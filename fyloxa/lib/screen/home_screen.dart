import 'package:flutter/material.dart';

import 'home_widgets/closests_pt_gym_card.dart';
import 'home_widgets/membership_card_fyloxa_premium.dart';
import 'home_widgets/popular_gyms_swiper.dart';

import './home_widgets/menu_page.dart';
import './home_widgets/profile_page.dart';
import './home_widgets/setting_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const HomeContent(),
    const ProfilePage(),
    const SettingScreen(),
    const MenuPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      /// ================= APP BAR =================
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xffF5F7FB),
        titleSpacing: 18,
        title: const Text(
          "Fyloxa Fitness",
          style: TextStyle(
            color: Color(0xff111827),
            fontWeight: FontWeight.w900,
            fontSize: 24,
            letterSpacing: -.5,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 18),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.05),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(
              Icons.notifications_none_rounded,
              color: Colors.black87,
            ),
          ),
        ],
      ),

      /// ================= BODY =================
      body: pages[currentIndex],

      /// ================= BOTTOM NAV =================
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.04),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          elevation: 0,
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xff2563EB),
          unselectedItemColor: Colors.grey,
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: "Profile",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_rounded),
              label: "Settings",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_rounded),
              label: "Menu",
            ),
          ],
        ),
      ),
    );
  }
}

/// ================= HOME CONTENT =================

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FyloxaPremiumCard(),
          const SizedBox(height: 28),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              "Closest Partner Gym",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w900,
                color: Color(0xff111827),
              ),
            ),
          ),

          const SizedBox(height: 14),

          GymCardWhite(
            image:
                "https://images.pexels.com/photos/841130/pexels-photo-841130.jpeg",
            gymName: "Power House Gym",
            price: "499",
            rating: "4.5",
            distance: "1.2 km",
          ),

          const SizedBox(height: 34),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              "Today's Deal",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: Color(0xff111827),
              ),
            ),
          ),

          const SizedBox(height: 18),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                Expanded(
                  child: _modernCard(
                    title: "Book Gym",
                    image:
                        "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=1200&auto=format&fit=crop",
                    gradient: const [
                      Color(0xff1D9BF0),
                      Color(0xff2563EB),
                    ],
                    buttonText: "Explore",
                    topTag: "0.8 KM",
                    glowColor: const Color(0xff2196F3),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _modernCard(
                    title: "Rent Equipment",
                    image:
                        "https://images.unsplash.com/photo-1517838277536-f5f99be501cd?q=80&w=1200&auto=format&fit=crop",
                    gradient: const [
                      Color(0xffC026D3),
                      Color(0xff9333EA),
                    ],
                    buttonText: "Rent Now",
                    topTag: "PRO GEAR",
                    glowColor: const Color(0xffC026D3),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 34),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              "Popular Gyms",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: Color(0xff111827),
              ),
            ),
          ),

          const SizedBox(height: 18),

          const PopularGymsSwiper(),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  /// ================= MODERN CARD =================
  static Widget _modernCard({
    required String title,
    required String image,
    required List<Color> gradient,
    required String buttonText,
    required String topTag,
    required Color glowColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: glowColor.withOpacity(.15)),
        boxShadow: [
          BoxShadow(
            color: glowColor.withOpacity(.08),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  height: 130,
                  width: double.infinity,
                  child: Image.network(image, fit: BoxFit.cover),
                ),
              ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.95),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    topTag,
                    style: TextStyle(
                      color: gradient.first,
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            title,
            style: const TextStyle(
              color: Color(0xff111827),
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 14),

          Container(
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradient),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: glowColor.withOpacity(.25),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    buttonText,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(right: 6),
                  height: 34,
                  width: 34,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.18),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}