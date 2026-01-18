import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const OsamhTVApp());
}

// ================== Translations (AR/EN) ==================
class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    "ar_YE": {
      "app_name": "ALBRA TV",
      "loading": "جاري تشغيل التطبيق...",
      "home": "الرئيسية",
      "live_instagram": "مباشر في انستقرام ومشاهدة الاضافات القادمة",
      "details": "التفاصيل",
      "server_yemen": "سيرفر القنوات اليمنية",
      "server_news": "سيرفر القنوات الإخبارية",
      "server_sport": "سيرفر القنوات الرياضية",
      "server_arab": "سيرفر القنوات العربية",
      "programmer": "صفحة المبرمج",
      "upgrade": "الترقية لإزالة الإعلانات",
      "support": "الدعم الفني",
      "updates": "تحديثات التطبيق",
      "about": "حول التطبيق",
      "follow_us": "تابعنا على",
      "dev": "تصميم وتطوير: م.  البراء محمد",
      "change_lang": "تغيير اللغة",
    },
    "en_US": {
      "app_name": "ALBRA TV",
      "loading": "Loading...",
      "home": "Home",
      "live_instagram": "Live on Instagram and watch upcoming updates",
      "details": "Details",
      "server_yemen": "Yemeni Channels Server",
      "server_news": "News Channels Server",
      "server_sport": "Sports Channels Server",
      "server_arab": "Arabic Channels Server",
      "programmer": "Developer Page",
      "upgrade": "Upgrade (Remove Ads)",
      "support": "Technical Support",
      "updates": "App Updates",
      "about": "About App",
      "follow_us": "Follow us",
      "dev": "Designed & Developed by: Albara Mohammed",
      "change_lang": "Change Language",
    },
  };
}

// ================== Controller ==================
class AppController extends GetxController {
  void toggleLanguage() {
    if (Get.locale?.languageCode == 'ar') {
      Get.updateLocale(const Locale('en', 'US'));
    } else {
      Get.updateLocale(const Locale('ar', 'YE'));
    }
  }
}

// ================== App ==================
class OsamhTVApp extends StatelessWidget {
  const OsamhTVApp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AppController());

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ALBRA TV',
      translations: AppTranslations(),
      locale: const Locale('ar', 'YE'),
      fallbackLocale: const Locale('en', 'US'),
      home: const SplashScreen(),
    );
  }
}

// ================== Splash Screen ==================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Get.offAll(() => const MainLayout());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC62828),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "app_name".tr,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "loading".tr,
              style: const TextStyle(color: Colors.white70, fontSize: 18),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: 250,
              child: LinearProgressIndicator(
                value: 0.49,
                backgroundColor: Colors.red[900],
                color: Colors.white,
                minHeight: 8,
              ),
            ),
            const SizedBox(height: 10),
            const Text("49%", style: TextStyle(color: Colors.white)),
            const SizedBox(height: 50),
            Text(
              "dev".tr,
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

// ================== Main Layout ==================
class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFC62828),
        title: Text("app_name".tr),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: "change_lang".tr,
            onPressed: controller.toggleLanguage,
          ),
          IconButton(icon: const Icon(Icons.history), onPressed: () {}),
          IconButton(icon: const Icon(Icons.stars_outlined), onPressed: () {}),
        ],
      ),

      // Drawer
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(top: 50, bottom: 20),
              width: double.infinity,
              decoration: const BoxDecoration(color: Color(0xFFC62828)),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.live_tv, color: Colors.red, size: 40),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "app_name".tr,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "loading".tr,
                    style:
                    const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            _buildDrawerItem(Icons.code, "programmer".tr),
            _buildDrawerItem(Icons.workspace_premium, "upgrade".tr),
            _buildDrawerItem(Icons.headset_mic, "support".tr),
            _buildDrawerItem(Icons.update, "updates".tr),
            _buildDrawerItem(Icons.info_outline, "about".tr),
            const Spacer(),
            const Divider(),
            Text("follow_us".tr),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                    icon: const Icon(Icons.install_mobile, color: Colors.blue),
                    onPressed: () {}),
                IconButton(
                    icon: const Icon(Icons.camera_alt, color: Colors.pink),
                    onPressed: () {}),
                IconButton(
                    icon: const Icon(Icons.facebook, color: Colors.blue),
                    onPressed: () {}),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),

      // Body
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner
            Container(
              margin: const EdgeInsets.all(12),
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: const DecorationImage(
                  image: NetworkImage('https://via.placeholder.com/400x200'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Instagram Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(
                padding:
                const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.red[400],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.play_circle_fill,
                        color: Colors.white, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "live_instagram".tr,
                        style:
                        const TextStyle(color: Colors.white, fontSize: 12),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              padding: const EdgeInsets.all(12),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.85,
              children: [
                _buildCategoryCard("server_yemen".tr, Icons.satellite_alt),
                _buildCategoryCard("server_news".tr, Icons.newspaper),
                _buildCategoryCard("server_sport".tr, Icons.sports_soccer),
                _buildCategoryCard("server_arab".tr, Icons.language),
              ],
            ),
          ],
        ),
      ),

      // Floating Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.red,
        child: const Icon(Icons.support_agent, color: Colors.white),
      ),
    );
  }

  static Widget _buildDrawerItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.red),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }

  static Widget _buildCategoryCard(String title, IconData icon) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(15)),
              ),
              child: Icon(icon, size: 50, color: Colors.grey[400]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: const StadiumBorder(),
            ),
            onPressed: () {
              Get.snackbar(
                "app_name".tr,
                title,
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            icon: const Icon(Icons.info_outline, size: 14, color: Colors.white),
            label: Text(
              "details".tr,
              style: const TextStyle(fontSize: 12, color: Colors.white),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
