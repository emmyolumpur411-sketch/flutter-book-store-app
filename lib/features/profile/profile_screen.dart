import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildProfileStats(),
            const SizedBox(height: 20),
            _buildMenuItems(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        color: AppTheme.primaryBlue,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Profile',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.settings, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Consumer<AuthProvider>(
              builder: (context, authProvider, child) {
                return Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white,
                      backgroundImage: authProvider.user?.photoURL != null
                          ? NetworkImage(authProvider.user!.photoURL!)
                          : null,
                      child: authProvider.user?.photoURL == null
                          ? Icon(
                              Icons.person,
                              size: 50,
                              color: AppTheme.primaryBlue,
                            )
                          : null,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      authProvider.isSignedIn
                          ? (authProvider.userDisplayName ?? 'User')
                          : 'Welcome',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      authProvider.isSignedIn
                          ? (authProvider.user?.email ?? 'No email')
                          : 'Please sign in to access your profile',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileStats() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        if (!authProvider.isSignedIn) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingLarge,
          ),
          child: Row(
            children: [
              _buildStatCard('Orders', '12', Icons.shopping_bag),
              const SizedBox(width: 12),
              _buildStatCard('Wishlist', '8', Icons.favorite),
              const SizedBox(width: 12),
              _buildStatCard('Reviews', '15', Icons.star),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatCard(String title, String count, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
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
          children: [
            Icon(icon, color: AppTheme.primaryBlue, size: 30),
            const SizedBox(height: 8),
            Text(
              count,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItems(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingLarge,
      ),
      child: Column(
        children: [
          // Personal Information - only for signed in users
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              if (authProvider.isSignedIn) {
                return Column(
                  children: [
                    _buildMenuItem(
                      icon: Icons.person_outline,
                      title: 'Personal Information',
                      onTap: () =>
                          Navigator.pushNamed(context, '/personal-info'),
                    ),
                    const SizedBox(height: 8),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),

          // Order History - only for signed in users
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              if (authProvider.isSignedIn) {
                return Column(
                  children: [
                    _buildMenuItem(
                      icon: Icons.history,
                      title: 'Order History',
                      onTap: () => Navigator.pushNamed(context, '/orders'),
                    ),
                    const SizedBox(height: 8),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),

          // Wishlist - only for signed in users
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              if (authProvider.isSignedIn) {
                return Column(
                  children: [
                    _buildMenuItem(
                      icon: Icons.favorite_outline,
                      title: 'Wishlist',
                      onTap: () => Navigator.pushNamed(context, '/wishlist'),
                    ),
                    const SizedBox(height: 8),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),

          // About - always visible
          _buildMenuItem(
            icon: Icons.info_outline,
            title: 'About',
            onTap: () => Navigator.pushNamed(context, '/about'),
          ),
          // Admin tools - visible to admin users or when not logged in for setup
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              if (authProvider.isAdmin || !authProvider.isSignedIn) {
                return Column(
                  children: [
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 8),
                    if (authProvider.isAdmin)
                      _buildMenuItem(
                        icon: Icons.admin_panel_settings,
                        title: 'Admin Panel',
                        onTap: () => Navigator.pushNamed(context, '/admin'),
                      ),
                    _buildMenuItem(
                      icon: Icons.storage,
                      title: 'Database Setup',
                      onTap: () => Navigator.pushNamed(context, '/admin/seed'),
                    ),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
          const SizedBox(height: 20),
          // Logout button - only visible when signed in
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              if (authProvider.isSignedIn) {
                return _buildMenuItem(
                  icon: Icons.logout,
                  title: 'Logout',
                  onTap: () => _showLogoutDialog(context),
                  isDestructive: true,
                );
              }
              return const SizedBox.shrink();
            },
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isDestructive ? Colors.red : AppTheme.primaryBlue,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isDestructive ? Colors.red : AppTheme.textPrimary,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey.shade400,
        ),
        onTap: onTap,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
