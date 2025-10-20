import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/services/data_seeding_service.dart';
import '../../../core/routing/app_router.dart';
import '../../../shared/providers/auth_provider.dart';

class DataSeedingScreen extends StatefulWidget {
  const DataSeedingScreen({super.key});

  @override
  State<DataSeedingScreen> createState() => _DataSeedingScreenState();
}

class _DataSeedingScreenState extends State<DataSeedingScreen> {
  final DataSeedingService _seedingService = DataSeedingService();
  bool _isSeeding = false;
  bool _isSeeded = false;
  String _status = '';

  // Admin user creation
  final _adminEmailController = TextEditingController();
  final _adminPasswordController = TextEditingController();
  final _adminNameController = TextEditingController();
  bool _isCreatingAdmin = false;

  @override
  void dispose() {
    _adminEmailController.dispose();
    _adminPasswordController.dispose();
    _adminNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Management'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const Icon(Icons.storage, size: 48, color: Colors.blue),
                      const SizedBox(height: 16),
                      Text(
                        'Database Setup',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Populate your Firestore database with initial product data',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Status
              if (_status.isNotEmpty)
                Card(
                  color: _isSeeded ? Colors.green[50] : Colors.orange[50],
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(
                          _isSeeded ? Icons.check_circle : Icons.info,
                          color: _isSeeded ? Colors.green : Colors.orange,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _status,
                            style: TextStyle(
                              color: _isSeeded
                                  ? Colors.green[800]
                                  : Colors.orange[800],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              const SizedBox(height: 32),

              // Admin User Creation
              _buildAdminUserSection(),

              const SizedBox(height: 32),

              // Actions
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Quick Actions',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),

                      ElevatedButton.icon(
                        onPressed: _isSeeding ? null : _seedData,
                        icon: _isSeeding
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.add_box),
                        label: Text(
                          _isSeeding
                              ? 'Seeding Database...'
                              : 'Seed Sample Data',
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.all(16),
                        ),
                      ),

                      const SizedBox(height: 12),

                      OutlinedButton.icon(
                        onPressed: _isSeeding ? null : _clearData,
                        icon: const Icon(Icons.delete_sweep, color: Colors.red),
                        label: const Text('Clear All Data'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          padding: const EdgeInsets.all(16),
                        ),
                      ),

                      const SizedBox(height: 24),

                      const Divider(),

                      const SizedBox(height: 16),

                      ElevatedButton.icon(
                        onPressed: () =>
                            Navigator.pushNamed(context, AppRouter.adminMain),
                        icon: const Icon(Icons.admin_panel_settings),
                        label: const Text('Go to Admin Panel'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(16),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Info
              Card(
                color: Colors.blue[50],
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.info, color: Colors.blue),
                          const SizedBox(width: 8),
                          Text(
                            'Sample Data Includes:',
                            style: TextStyle(
                              color: Colors.blue[800],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '• 10+ sample products across different categories\n'
                        '• Product categories (Fiction, Fantasy, Mystery, etc.)\n'
                        '• Images, prices, and stock information\n'
                        '• Ready for immediate testing',
                        style: TextStyle(color: Colors.blue[700]),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _seedData() async {
    setState(() {
      _isSeeding = true;
      _status = 'Preparing to seed database...';
    });

    try {
      setState(() {
        _status = 'Creating categories...';
      });
      await _seedingService.seedCategories();

      setState(() {
        _status = 'Adding sample products...';
      });
      await _seedingService.seedProducts();

      setState(() {
        _status = 'Database seeded successfully! Ready to use.';
        _isSeeded = true;
        _isSeeding = false;
      });

      // Show success dialog
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
            title: const Text('Success!'),
            content: const Text(
              'Your database has been populated with sample data. '
              'You can now browse products and test the application.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.pushNamed(context, AppRouter.adminMain);
                },
                child: const Text('Go to Admin Panel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.pushNamed(context, AppRouter.home);
                },
                child: const Text('View Products'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      setState(() {
        _status = 'Error seeding database: $e';
        _isSeeding = false;
        _isSeeded = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _clearData() async {
    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text(
          'Are you sure you want to delete all products and categories? '
          'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );

    if (shouldClear == true) {
      setState(() {
        _isSeeding = true;
        _status = 'Clearing database...';
      });

      try {
        await _seedingService.clearAllData();

        setState(() {
          _status = 'Database cleared successfully.';
          _isSeeding = false;
          _isSeeded = false;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Database cleared successfully'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        setState(() {
          _status = 'Error clearing database: $e';
          _isSeeding = false;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
          );
        }
      }
    }
  }

  Widget _buildAdminUserSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Create Admin User',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Create an admin user for testing the admin panel',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
            ),
            const SizedBox(height: 16),

            // Admin Name Field
            TextFormField(
              controller: _adminNameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                hintText: 'Enter admin full name',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            // Admin Email Field
            TextFormField(
              controller: _adminEmailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                hintText: 'Enter admin email',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 12),

            // Admin Password Field
            TextFormField(
              controller: _adminPasswordController,
              decoration: const InputDecoration(
                labelText: 'Password',
                hintText: 'Enter admin password',
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),

            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: _isCreatingAdmin ? null : _createAdminUser,
              icon: _isCreatingAdmin
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.admin_panel_settings),
              label: Text(
                _isCreatingAdmin ? 'Creating Admin...' : 'Create Admin User',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),

            const SizedBox(height: 12),

            OutlinedButton.icon(
              onPressed: () {
                // Pre-fill with demo admin credentials
                _adminNameController.text = 'Admin User';
                _adminEmailController.text = 'admin@example.com';
                _adminPasswordController.text = 'admin123';
              },
              icon: const Icon(Icons.quickreply),
              label: const Text('Fill Demo Admin'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _createAdminUser() async {
    if (_adminEmailController.text.isEmpty ||
        _adminPasswordController.text.isEmpty ||
        _adminNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _isCreatingAdmin = true;
    });

    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final success = await authProvider.createAdminUser(
        _adminEmailController.text.trim(),
        _adminPasswordController.text,
        _adminNameController.text.trim(),
      );

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Admin user created successfully!'),
            backgroundColor: Colors.green,
          ),
        );

        // Clear the form
        _adminEmailController.clear();
        _adminPasswordController.clear();
        _adminNameController.clear();
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                authProvider.errorMessage ?? 'Failed to create admin user',
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isCreatingAdmin = false;
        });
      }
    }
  }
}
