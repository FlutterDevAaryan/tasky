import 'package:flutter/material.dart';
import 'package:tasky/models/user.dart';
import 'package:tasky/screens/dashboard_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  final String userEmail;
  final String userName;

  const RoleSelectionScreen({
    super.key,
    required this.userEmail,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
              Color(0xFFf093fb),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                // Header
                const SizedBox(height: 40),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.verified_user,
                        size: 48,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Welcome, $userName!',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Choose your role to continue',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // Role selection cards
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // First row - Owner and Admin
                        Row(
                          children: [
                            Expanded(
                              child: _buildRoleCard(
                                context,
                                UserRole.owner,
                                'Owner',
                                Icons.admin_panel_settings,
                                'Full system access',
                                Colors.orange.shade400,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildRoleCard(
                                context,
                                UserRole.admin,
                                'Admin',
                                Icons.manage_accounts,
                                'Manage tasks & users',
                                Colors.blue.shade400,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        
                        // Second row - Contractor and Teacher
                        Row(
                          children: [
                            Expanded(
                              child: _buildRoleCard(
                                context,
                                UserRole.contractor,
                                'Contractor',
                                Icons.engineering,
                                'Physical work tasks',
                                Colors.purple.shade400,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildRoleCard(
                                context,
                                UserRole.teacher,
                                'Teacher',
                                Icons.school,
                                'Academic tasks',
                                Colors.teal.shade400,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        
                        // Third row - Employee (centered)
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.5,
                          child: _buildRoleCard(
                            context,
                            UserRole.employee,
                            'Employee',
                            Icons.person,
                            'Work on assigned tasks',
                            Colors.green.shade400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(
    BuildContext context,
    UserRole role,
    String title,
    IconData icon,
    String description,
    Color color,
  ) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        onTap: () {
          final user = User(
            id: '1',
            name: userName,
            email: userEmail,
            role: role,
          );
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => DashboardScreen(user: user),
            ),
          );
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.1),
                color.withOpacity(0.05),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 28,
                    color: color,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade600,
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 