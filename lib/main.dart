import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const NovemberAppsApp());
}

class NovemberAppsApp extends StatelessWidget {
  const NovemberAppsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF6366F1),
        background: Color(0xFF020617),
        surface: Color(0xFF0F172A),
      ),
      scaffoldBackgroundColor: const Color(0xFF020617),
      textTheme: GoogleFonts.interTextTheme(
        ThemeData.dark().textTheme.apply(
              bodyColor: const Color(0xFFF9FAFB),
              displayColor: const Color(0xFFF9FAFB),
            ),
      ),
      cardTheme: CardTheme(
        color: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 2,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF020617),
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Color(0xFFF9FAFB),
          fontWeight: FontWeight.w700,
          fontSize: 20,
        ),
        elevation: 0,
      ),
    );

    return MaterialApp(
      title: 'November Apps',
      theme: theme,
      home: const NovemberAppsPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class NovemberAppsPage extends StatelessWidget {
  const NovemberAppsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('November Apps'),
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: novemberApps.length,
          itemBuilder: (context, index) {
            final app = novemberApps[index];
            return NovemberAppCard(app: app);
          },
        ),
      ),
    );
  }
}

class NovemberAppCard extends StatelessWidget {
  const NovemberAppCard({super.key, required this.app});

  final NovemberApp app;

  Future<void> _openUrl(BuildContext context) async {
    final uri = Uri.parse(app.appUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تعذر فتح الرابط'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => _openUrl(context),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.15),
                child: Text(
                  app.day.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF9FAFB),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      app.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      app.shortDescription,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF9CA3AF),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          height: 64,
                          width: 64,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.04),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Image.asset(
                            'assets/apps/${app.imageAsset}',
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () => _openUrl(context),
                          icon: const Icon(Icons.open_in_new, color: Color(0xFF6366F1)),
                          label: const Text(
                            'عرض التطبيق',
                            style: TextStyle(color: Color(0xFF6366F1)),
                          ),
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFF6366F1),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NovemberApp {
  const NovemberApp({
    required this.day,
    required this.date,
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.imageAsset,
    required this.appUrl,
  });

  final int day;
  final String date;
  final String id;
  final String title;
  final String shortDescription;
  final String imageAsset;
  final String appUrl;
}

const List<NovemberApp> novemberApps = [
  NovemberApp(
    day: 1,
    date: '2025-11-01',
    id: 'jewelx',
    title: 'Jewelx',
    shortDescription: 'تطبيق بيع مجوهرات وساعات ومقتنيات ثمينة',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 2,
    date: '2025-11-02',
    id: 'saha',
    title: 'saha',
    shortDescription: 'حجوزات ملاعب ومسارات رياضية',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 3,
    date: '2025-11-03',
    id: 'travelmate',
    title: 'travelmate',
    shortDescription: 'حجوزات رحلات',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 4,
    date: '2025-11-04',
    id: 'green_bite',
    title: 'green bite',
    shortDescription: 'وجبات طعام وحساب سعرات',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 5,
    date: '2025-11-05',
    id: 'mawaid',
    title: 'mawaid',
    shortDescription: 'تطبيق محفظة',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 6,
    date: '2025-11-06',
    id: 'neo_brutalist_polls',
    title: 'Neo Brutalist Polls',
    shortDescription: 'تطبيق تصويت شخصي',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 7,
    date: '2025-11-07',
    id: 'brewbliss_market',
    title: 'brewbliss market',
    shortDescription: 'تطبيق شراء قهوة',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 8,
    date: '2025-11-08',
    id: 'neoestate_fusion_v2',
    title: 'neoestate fusion v2',
    shortDescription: 'تطبيق بيع عقارات وطلب تمويل',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 9,
    date: '2025-11-09',
    id: 'daily_bubble_digest',
    title: 'daily bubble digest',
    shortDescription: 'تطبيق يعرض الأحداث اليومية',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 10,
    date: '2025-11-10',
    id: 'neo_catalog_app',
    title: 'neo catalog app',
    shortDescription: 'كتالوج متعدد الاستخدام',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 11,
    date: '2025-11-11',
    id: 'smart_air_devices',
    title: 'smart_air_devices',
    shortDescription: 'كتالوج بيع ادوات هواء ذكية',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 12,
    date: '2025-11-12',
    id: 'aicovers',
    title: 'aicovers',
    shortDescription: 'تطبيق توزيع صوتيات ذكاء صناعي',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 13,
    date: '2025-11-13',
    id: 'voxa',
    title: 'voxa',
    shortDescription: 'تطبيق ادارة وتشغيل موسيقى',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 14,
    date: '2025-11-14',
    id: 'fitpro_coach',
    title: 'fitpro_coach',
    shortDescription: 'تطبيق مدرب ومسجل برامج رياضي شخصي',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 15,
    date: '2025-11-15',
    id: 'driver_ride_hailing',
    title: 'driver ride hailing',
    shortDescription: 'تطبيق ادارة التوصيل والانتقال',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 16,
    date: '2025-11-16',
    id: 'food_delivery',
    title: 'food delivery',
    shortDescription: 'تطبيق حجز مطاعم وشراء وجبات طعام',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 17,
    date: '2025-11-17',
    id: 'connecq_productivity',
    title: 'connecq productivity',
    shortDescription: 'تطبيق ادارة شخصية',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 18,
    date: '2025-11-18',
    id: 'ev_smart_companion',
    title: 'ev_smart_companion',
    shortDescription: 'تطبيق ادارة السيارة',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 19,
    date: '2025-11-19',
    id: 'nuviq_event_collections',
    title: 'nuviq_event_collections',
    shortDescription: 'تطبيق رحلات وتتبع احداث',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 20,
    date: '2025-11-20',
    id: 'nova_sports',
    title: 'nova_sports',
    shortDescription: 'تطبيق تتبع مباريات كرة القدم',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 21,
    date: '2025-11-21',
    id: 'roamify',
    title: 'roamify',
    shortDescription: 'تطبيق تتبع رحلات',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 22,
    date: '2025-11-22',
    id: 'modern_bilingual',
    title: 'Modern bilingual',
    shortDescription: 'تطبيق تأجر شقق ومساكن',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 23,
    date: '2025-11-23',
    id: 'lingua_tutor',
    title: 'lingua tutor',
    shortDescription: 'تطبيق رحلات وتتبع احداث',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 24,
    date: '2025-11-24',
    id: 'skincare_ecommerce',
    title: 'skincare_ecommerce',
    shortDescription: 'تطبيق العناية بالبشرة',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 25,
    date: '2025-11-25',
    id: 'pawadopt_app',
    title: 'pawadopt_app',
    shortDescription: 'تطبيق العناية الحيوانات الاليفة',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 26,
    date: '2025-11-26',
    id: 'audiobook_ebooks',
    title: 'audiobook_ebooks',
    shortDescription: 'تطبيق كتب صوتيه',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 27,
    date: '2025-11-27',
    id: 'neon_diet',
    title: 'neon_diet',
    shortDescription: 'تطبيق تتبع الكالوري والانظمة الغذائية الصحية',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 28,
    date: '2025-11-28',
    id: 'health_ai_checkup',
    title: 'health_ai_checkup',
    shortDescription: 'تطبيق تتبع الصحة الشخصية',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 29,
    date: '2025-11-29',
    id: 'nex_ride_ai_mobility',
    title: 'nex_ride_ai_mobility',
    shortDescription: 'تطبيق تتبع السيارات والمركبات',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
  NovemberApp(
    day: 30,
    date: '2025-11-30',
    id: 'gym_passport',
    title: 'gym passport',
    shortDescription: 'تطبيق ادارة النادي وعمل اشتراك متخصص',
    imageAsset: 'Image UI',
    appUrl: 'Link',
  ),
];
