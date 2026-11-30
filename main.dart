
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileDemo(),
    );
  }
}

class ProfileDemo extends StatelessWidget {
  const ProfileDemo({super.key});

  // NOTE: Màu sắc dùng chung
  static const Color primaryColor = Color(0xFF2563EB);
  static const Color textColor = Color(0xFF0F172A);
  static const Color subTextColor = Color(0xFF64748B);
  static const Color borderColor = Color(0xFFE2E8F0);

  // NOTE: Tạo chip kỹ năng
  Widget skillItem(
    String title,
    IconData icon,
    Color background,
    Color foreground,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: foreground),
          const SizedBox(width: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }

  // NOTE: Tạo một mục thống kê
  Widget statItem(String number, String label) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: subTextColor,
            ),
          ),
        ],
      ),
    );
  }

  // NOTE: Tạo một dòng thông tin liên hệ
  Widget contactRow(IconData icon, String value) {
    return SizedBox(
      height: 63,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(
                icon,
                size: 21,
                color: const Color(0xFF475569),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF475569),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 24,
              color: Color(0xFF64748B),
            ),
          ],
        ),
      ),
    );
  }

  // NOTE: Tạo thẻ dự án
  Widget projectCard(
    String image,
    String title,
    String subtitle,
  ) {
    return Expanded(
      child: Container(
        height: 185,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              height: 115,
              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      color: subTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 44, 24, 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // NOTE: TOP BAR - WIDTH 342, HEIGHT 48
              SizedBox(
                width: double.infinity,
                height: 48,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 20,
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    const Text(
                      'Profile',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.share_outlined,
                        size: 21,
                      ),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // NOTE: AVATAR VÀ THÔNG TIN CÁ NHÂN
              Center(
                child: Column(
                  children: [
                    // NOTE: AVATAR - VÒNG NGOÀI 140x140
                    // NOTE: VÒNG TRONG 128x128
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 140,
                          height: 140,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFE2E8F0),
                              width: 3,
                            ),
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'images/avatar.png',
                              width: 128,
                              height: 128,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        // NOTE: TICK XANH - 32x32
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: const Color(0xFF2993D1),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 3,
                              ),
                            ),
                            child: const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 21,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    const Text(
                      'Alex Rivers',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Senior Flutter Developer',
                      style: TextStyle(
                        fontSize: 14,
                        color: subTextColor,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 15,
                          color: subTextColor,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Tokyo, Japan',
                          style: TextStyle(
                            fontSize: 12,
                            color: subTextColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 26),

              // NOTE: STATISTICS
              Container(
                width: double.infinity,
                height: 78,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    statItem('148', 'Projects'),
                    statItem('9 Yrs', 'Experience'),
                    statItem('4.9', 'Rating'),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // NOTE: ABOUT ME - WIDTH 342, HEIGHT 113
              SizedBox(
                width: double.infinity,
                height: 113,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'About Me',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Passionate Flutter developer with 9 years of experience '
                      'building beautiful and high-performance mobile applications. '
                      'I love creating seamless user experiences.',
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: subTextColor,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // NOTE: SKILLS - WIDTH 342, HEIGHT 105
              SizedBox(
                width: double.infinity,
                height: 105,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Skills & Expertise',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        skillItem(
                          'Flutter',
                          Icons.flutter_dash,
                          const Color(0xFFE0F2FE),
                          const Color(0xFF0284C7),
                        ),
                        skillItem(
                          'Dart',
                          Icons.code,
                          const Color(0xFFDCFCE7),
                          const Color(0xFF15803D),
                        ),
                        skillItem(
                          'Clean Arch',
                          Icons.layers,
                          const Color(0xFFFCE7F3),
                          const Color(0xFFBE123C),
                        ),
                        skillItem(
                          'UI/UX',
                          Icons.design_services,
                          const Color(0xFFF3E8FF),
                          const Color(0xFF7E22CE),
                        ),
                        skillItem(
                          'Firebase',
                          Icons.local_fire_department,
                          const Color(0xFFFEF3C7),
                          const Color(0xFFB45309),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // NOTE: FEATURED PROJECTS
              const Text(
                'Featured Projects',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 185,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    projectCard(
                      'images/project_eshop.png',
                      'E-Shop Flutter',
                      'Mobile App • 2026',
                    ),
                    const SizedBox(width: 12),
                    projectCard(
                      'images/project.png',
                      'Crypto Vault',
                      'Finance • Dash App',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // NOTE: CONTACT INFORMATION - 3 HÀNG
              Container(
                width: double.infinity,
                height: 236,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: borderColor,
                    width: 1,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    // NOTE: Tiêu đề
                    SizedBox(
                      height: 77,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF1F5F9),
                                borderRadius: BorderRadius.circular(13),
                              ),
                              child: const Icon(
                                Icons.alternate_email,
                                size: 22,
                                color: Color(0xFF475569),
                              ),
                            ),
                            const SizedBox(width: 16),
                            const Expanded(
                              child: Text(
                                'Contact Information',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right,
                              size: 24,
                              color: subTextColor,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFF1F5F9),
                    ),

                    contactRow(
                      Icons.mail,
                      'alex.rivers@email.com',
                    ),

                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFF1F5F9),
                    ),

                    contactRow(
                      Icons.phone,
                      '+81 (90) 1234-5678',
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
