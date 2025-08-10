import 'package:flutter/material.dart';
import '../main.dart';
import 'scan_leaf_screen.dart';
import 'cocos_chat_screen.dart';
import 'how_to_use_screens.dart';
import 'after_login_screens.dart';

/// Home Screen for CocoCare App
/// Main navigation screen with access to all app features
class HomeScreen extends StatefulWidget {
  final String userName;
  final String userRole;
  
  const HomeScreen({
    super.key,
    required this.userName,
    required this.userRole,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Navigation items
  final List<NavigationItem> _navigationItems = [
    NavigationItem(
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      label: 'Home',
    ),
    NavigationItem(
      icon: Icons.camera_alt_outlined,
      selectedIcon: Icons.camera_alt,
      label: 'Scan',
    ),
    NavigationItem(
      icon: Icons.history_outlined,
      selectedIcon: Icons.history,
      label: 'History',
    ),
    NavigationItem(
      icon: Icons.chat_outlined,
      selectedIcon: Icons.chat,
      label: 'Chat',
    ),
    NavigationItem(
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
      label: 'Profile',
    ),
  ];

  /// Handles navigation tab selection
  void _onItemTapped(int index) {
    // Handle navigation based on index
    if (index == 1) {
      // Navigate to scan screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ScanLeafScreen(
            userName: widget.userName,
            userRole: widget.userRole,
          ),
        ),
      );
      return;
    } else if (index == 3) {
      // Navigate to chat screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CocosChatScreen(
            userName: widget.userName,
            userRole: widget.userRole,
          ),
        ),
      );
      return;
    }
    
    setState(() {
      _selectedIndex = index;
    });
  }

  /// Returns the appropriate screen based on selected index
  Widget _getSelectedScreen() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return const MyHomePage(); // This won't be used due to navigation
      case 2:
        return _buildHistoryTab();
      case 3:
        return _buildChatTab(); // This won't be used due to navigation
      case 4:
        return _buildProfileTab();
      default:
        return _buildHomeTab();
    }
  }

  /// Builds the home tab content
  Widget _buildHomeTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Section
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF4A7C59), Color(0xFF2E7D32)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back,',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        widget.userName.isNotEmpty ? widget.userName : 'User',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Ready to detect coconut diseases?',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  widget.userRole == 'farmer' ? Icons.agriculture : Icons.person_outline,
                  color: Colors.white,
                  size: 40,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Quick Actions
          const Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Action Cards
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              _buildActionCard(
                title: 'Scan Leaf',
                subtitle: 'Detect diseases',
                icon: Icons.camera_alt,
                color: const Color(0xFF4A7C59),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ScanLeafScreen(
                        userName: widget.userName,
                        userRole: widget.userRole,
                      ),
                    ),
                  );
                },
              ),
              _buildActionCard(
                title: 'CoCo Chat',
                subtitle: 'AI assistant',
                icon: Icons.smart_toy,
                color: const Color(0xFF2E7D32),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CocosChatScreen(
                        userName: widget.userName,
                        userRole: widget.userRole,
                      ),
                    ),
                  );
                },
              ),
              _buildActionCard(
                title: 'View History',
                subtitle: 'Past scans',
                icon: Icons.history,
                color: const Color(0xFF388E3C),
                onTap: () => _onItemTapped(2),
              ),
              _buildActionCard(
                title: 'How to Use',
                subtitle: 'Learn & Guide',
                icon: Icons.help_outline,
                color: const Color(0xFF1B5E20),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HowToUseTextScreen(),
                    ),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Tutorial shortcut button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AfterLoginTakePhotoScreen(
                      userName: widget.userName,
                      userRole: widget.userRole,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF4A7C59),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: const Color(0xFF4A7C59).withOpacity(0.3),
                    width: 1,
                  ),
                ),
              ),
              icon: const Icon(Icons.play_circle_outline),
              label: const Text(
                'Start Tutorial Guide',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds an action card widget
  Widget _buildActionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 32,
                color: color,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: color.withOpacity(0.7),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the history tab content
  Widget _buildHistoryTab() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'Disease History',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'View your past disease detection results',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  /// Builds the chat tab content
  Widget _buildChatTab() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.chat, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'Chat Assistant',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Get help and guidance from our AI assistant',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  /// Builds the profile tab content
  Widget _buildProfileTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Profile Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF4A7C59).withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: const Color(0xFF4A7C59),
                  child: Icon(
                    widget.userRole == 'farmer' ? Icons.agriculture : Icons.person_outline,
                    size: 32,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName.isNotEmpty ? widget.userName : 'User',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        widget.userRole == 'farmer' ? 'Farmer' : 'Crop Adviser',
                        style: const TextStyle(
                          color: Color(0xFF4A7C59),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Profile Options
          const Text(
            'Profile Settings',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          
          const SizedBox(height: 16),
          
          // Settings List
          const ListTile(
            leading: Icon(Icons.edit),
            title: Text('Edit Profile'),
            trailing: Icon(Icons.arrow_forward_ios),
          ),
          const ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Notifications'),
            trailing: Icon(Icons.arrow_forward_ios),
          ),
          const ListTile(
            leading: Icon(Icons.help),
            title: Text('Help & Support'),
            trailing: Icon(Icons.arrow_forward_ios),
          ),
          const ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            trailing: Icon(Icons.arrow_forward_ios),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 1 ? null : AppBar(
        title: Text(_navigationItems[_selectedIndex].label),
        backgroundColor: const Color(0xFF4A7C59),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _getSelectedScreen(),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xFF4A7C59),
        unselectedItemColor: Colors.grey,
        items: _navigationItems.map((item) {
          final index = _navigationItems.indexOf(item);
          return BottomNavigationBarItem(
            icon: Icon(
              _selectedIndex == index ? item.selectedIcon : item.icon,
            ),
            label: item.label,
          );
        }).toList(),
      ),
    );
  }
}

/// Navigation item model
class NavigationItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  NavigationItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
}
