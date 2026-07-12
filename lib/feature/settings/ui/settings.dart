import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pet_nest/core/theme/app_assets.dart';
import 'package:pet_nest/core/theme/app_color.dart';
import 'package:pet_nest/feature/auth/ui/login.dart';

class Settingsscreen extends StatefulWidget {
  const Settingsscreen({super.key});

  @override
  State<Settingsscreen> createState() => _SettingsscreenState();
}

class _SettingsscreenState extends State<Settingsscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,

        title: const Row(
          children: [
            Text(
              "Settings",
              style: TextStyle(
                fontFamily: "DM Sans",
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.settings, color: Color(0xFFC9BFE0), size: 30),
          ],
        ),

        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF43A047),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(.25),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: AssetImage(AppAssets.profile),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            FirebaseAuth.instance.currentUser?.displayName ?? "User",
                            style: const TextStyle(
                              fontFamily: "DM Sans",
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            FirebaseAuth.instance.currentUser?.email ?? "No email",
                            style: TextStyle(
                              fontFamily: "DM Sans",
                              fontSize: 14,
                              color: Colors.white.withOpacity(.9),
                            ),
                          ),

                          const SizedBox(height: 10),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Premium",
                                  style: TextStyle(
                                    color: Color(0xFF43A047),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Text("⭐"),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(.15),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.edit_outlined,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              sectionTitle("Account"),
              SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    settingTile(
                      icon: Icons.person_outline,
                      title: "Edit Profile",
                      trailing: Icon(Icons.arrow_forward_ios_rounded, size: 18),
                    ),

                    settingTile(
                      icon: Icons.lock_outline,
                      title: "change password",
                      trailing: Icon(Icons.arrow_forward_ios_rounded, size: 18),
                    ),

                    settingTile(
                      icon: Icons.email_outlined,
                      title: "Email Alerts",
                      trailing: Switch(
                        value: true,
                        onChanged: (value) {},
                        activeColor: Colors.white,
                        activeTrackColor: AppColors.appprimary,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: const Color(0xffE5E7EB),
                        trackOutlineColor: WidgetStatePropertyAll(
                          Colors.transparent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              sectionTitle("Preferences"),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    settingTile(
                      icon: Icons.notifications_none,
                      title: "Notifications",
                      trailing: Switch(
                        value: true,
                        onChanged: (_) {},
                        activeColor: Colors.white,
                        activeTrackColor: AppColors.appprimary,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: const Color(0xffE5E7EB),
                        trackOutlineColor: WidgetStatePropertyAll(
                          Colors.transparent,
                        ),
                      ),
                    ),
                    settingTile(
                      icon: Icons.dark_mode_outlined,
                      title: "Dark Mode",
                      trailing: Switch(
                        value: false,
                        onChanged: (_) {},
                        activeColor: Colors.white,
                        activeTrackColor: AppColors.appprimary,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: const Color(0xffE5E7EB),
                        trackOutlineColor: WidgetStatePropertyAll(
                          Colors.transparent,
                        ),
                      ),
                    ),

                    settingTile(
                      icon: Icons.language,
                      title: "Language",
                      trailing: const Text("English"),
                      showDivider: false,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              sectionTitle("Support"),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    settingTile(
                      icon: Icons.privacy_tip_outlined,
                      title: "Privacy Policy",
                      trailing: Icon(Icons.arrow_forward_ios_rounded, size: 18),
                    ),
                    settingTile(
                      icon: Icons.help_outline,
                      title: "Help Center",
                      trailing: Icon(Icons.arrow_forward_ios_rounded, size: 18),
                    ),

                    settingTile(
                      icon: Icons.description_outlined,
                      title: "About PetNest",
                      trailing: const Text("1.0.0"),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),

                child: settingTile(
                  icon: Icons.logout,
                  title: "Logout",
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

                  showDivider: false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(left: 8, bottom: 10),
    child: Text(
      title,
      style: const TextStyle(
        color: Color(0xff9CA3AF),
        fontSize: 18,
        fontWeight: FontWeight.bold,
        letterSpacing: 1,
      ),
    ),
  );
}

Widget settingTile({
  required IconData icon,
  required String title,
  Widget? trailing,
  VoidCallback? onTap,
  bool showDivider = true,
}) {
  return Column(
    children: [
      ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
        leading: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: const Color(0xffF3F4F6),
          ),
          width: 40,
          height: 40,
          child: Icon(icon, color: const Color(0xff98A2B3), size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
        ),
        trailing: trailing,
      ),

      if (showDivider)
        Divider(
          height: 1,
          thickness: 0.3,
          color: Colors.grey.shade200,
          indent: 60,
          endIndent: 20,
        ),
    ],
  );
}
