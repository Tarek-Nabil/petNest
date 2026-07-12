import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pet_nest/core/theme/app_assets.dart';
import 'package:pet_nest/core/theme/app_color.dart';
import 'package:pet_nest/feature/auth/ui/login.dart';


class profilescreen extends StatefulWidget {
  const profilescreen({super.key});

  @override
  State<profilescreen> createState() => _profilescreenState();
}

class _profilescreenState extends State<profilescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 250,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: const BoxDecoration(color: Color(0xFF43A047)),
                    child: Stack(
                      children: [
                        Positioned(
                          top: -60,
                          right: -40,
                          child: Container(
                            width: 180,
                            height: 180,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(.08),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 55, 20, 20),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                children: [
                                  CircleAvatar(
                                    radius: 34,
                                    backgroundImage: AssetImage(
                                      AppAssets.profile,
                                    ),
                                  ),

                                  Positioned(
                                    right: 0,
                                    bottom: 0,
                                    child: Container(
                                      width: 22,
                                      height: 22,
                                      decoration: BoxDecoration(
                                        color: Colors.orange,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.edit,
                                        color: Colors.white,
                                        size: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(width: 16),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      FirebaseAuth.instance.currentUser?.displayName ?? 'User',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 26,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      FirebaseAuth.instance.currentUser?.email ?? 'No email',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(.9),
                                        fontSize: 15,
                                      ),
                                    ),

                                    const SizedBox(height: 12),

                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            "Premium Member",
                                            style: TextStyle(
                                              color: Color(0xFF43A047),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          SizedBox(width: 4),
                                          Text("🌼"),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: -20,
                    child: Container(
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.08),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(child: statItem("24", "Orders")),
                          Container(
                            width: 1,
                            height: 50,
                            color: Colors.grey.shade300,
                          ),
                          Expanded(child: statItem("3", "Pets")),
                          Container(
                            width: 1,
                            height: 50,
                            color: Colors.grey.shade300,
                          ),
                          Expanded(child: statItem("18", "Reviews")),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  profileMenuItem(
                    icon: Icons.inventory_2_outlined,
                    title: "My Orders",
                    badge: "3",
                    onTap: () {},
                  ),

                  profileMenuItem(
                    icon: Icons.calendar_month,
                    title: "My Appointments",
                    badge: "1",
                    badgeColor: Colors.blue,
                    iconBackground: Color(0xFFEAF3FF),
                    iconColor: Colors.blue,
                    onTap: () {},
                  ),

                  profileMenuItem(
                    icon: Icons.favorite,
                    title: "Favorites",
                    badge: "12",
                    badgeColor: Colors.pink,
                    iconBackground: Color(0xFFFFEEF5),
                    iconColor: Colors.pink,
                    onTap: () {},
                  ),

                  profileMenuItem(
                    icon: Icons.location_on,
                    title: "Saved Addresses",
                    iconBackground: Color(0xFFF8EEFF),
                    iconColor: Colors.purple,
                    onTap: () {},
                  ),

                  profileMenuItem(
                    icon: Icons.credit_card,
                    title: "Payment Methods",
                    iconBackground: Color(0xFFEAF8F0),
                    iconColor: Colors.green,
                    onTap: () {},
                  ),

                  profileMenuItem(
                    icon: Icons.support_agent,
                    title: "Customer Support",
                    iconBackground: Color(0xFFF5F5F5),
                    iconColor: Colors.grey,
                    onTap: () {},
                  ),
                  SizedBox(height: 15),

                  profileMenuItem(
                    icon: Icons.logout,
                    title: "Logout",
                    isLogout: true,
                    iconBackground: Color(0xFFFFEBEE),
                    iconColor: Colors.red,
                    onTap: () async {
                      await FirebaseAuth.instance.signOut();
                      if (context.mounted) {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                          (route) => false,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget statItem(String number, String title) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        number,
        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      ),

      const SizedBox(height: 4),

      Text(title, style: const TextStyle(color: Colors.grey, fontSize: 14)),
    ],
  );
}

Widget profileMenuItem({
  required IconData icon,
  required String title,
  Color iconBackground = const Color(0xFFFDF4E7),
  Color iconColor = const Color(0xFFFF9800),
  String? badge,
  Color badgeColor = Colors.orange,
  bool isLogout = false,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isLogout ? const Color(0xFFFFF4F4) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isLogout ? Border.all(color: const Color(0xFFFFD9D9)) : null,
        boxShadow: isLogout
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(.05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: isLogout ? Colors.red : const Color(0xFF1A1A1A),
              ),
            ),
          ),

          if (badge != null)
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: badgeColor,
                shape: BoxShape.circle,
              ),
              child: Text(
                badge,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

          const SizedBox(width: 12),

          const Icon(Icons.chevron_right, color: Color(0xFFD0D5DD)),
        ],
      ),
    ),
  );
}
