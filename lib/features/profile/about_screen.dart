import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String _appVersion = 'Loading...';
  String _buildNumber = '';

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
  }

  Future<void> _loadAppInfo() async {
    // Using hardcoded version info since package_info_plus is not available
    setState(() {
      _appVersion = '1.0.0';
      _buildNumber = '1';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryBlue,
        title: const Text('About', style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Logo and Name
            Center(
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryBlue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.shopping_bag,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'BabyShopHub',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  Text(
                    'Version $_appVersion ($_buildNumber)',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // About Section
            _buildSection(
              'About BabyShopHub',
              'Your one-stop solution for all baby products. We provide quality, safe, and affordable products for your little ones from birth to toddler years.',
            ),

            const SizedBox(height: 24),

            // Mission Section
            _buildSection(
              'Our Mission',
              'To make parenting easier by providing parents with access to high-quality, safe, and affordable baby products. We believe every child deserves the best start in life.',
            ),

            const SizedBox(height: 24),

            // Features Section
            _buildSection(
              'Features',
              '• Wide range of baby products\n'
                  '• Secure online shopping\n'
                  '• Fast delivery\n'
                  '• Quality assurance\n'
                  '• Customer support\n'
                  '• Easy returns',
            ),

            const SizedBox(height: 24),

            // Contact Information
            _buildSection(
              'Contact Us',
              'Email: support@babyshop.com\n'
                  'Phone: +1 (555) 123-4567\n'
                  'Website: www.babyshop.com',
            ),

            const SizedBox(height: 24),

            // Social Media
            _buildSection(
              'Follow Us',
              'Stay connected with us on social media for the latest updates, tips, and exclusive offers.',
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialButton('Facebook', Icons.facebook),
                const SizedBox(width: 16),
                _buildSocialButton('Instagram', Icons.camera_alt),
                const SizedBox(width: 16),
                _buildSocialButton('Twitter', Icons.message),
              ],
            ),

            const SizedBox(height: 40),

            // Legal Section
            _buildSection(
              'Legal',
              '• Privacy Policy\n'
                  '• Terms of Service\n'
                  '• Cookie Policy\n'
                  '• Return Policy',
            ),

            const SizedBox(height: 40),

            // Copyright
            Center(
              child: Text(
                '© 2024 BabyShopHub. All rights reserved.',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton(String platform, IconData icon) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Opening $platform...')));
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, color: AppTheme.primaryBlue),
      ),
    );
  }
}
