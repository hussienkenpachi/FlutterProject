import 'package:flutter/material.dart';
import 'package:practice/Home.dart';

// This is the main entry point of the application.
void main() {
  // The runApp function takes a widget and makes it the root of the widget tree.
  runApp(const SettingsApp());
}

// The root widget of our application. It sets up the MaterialApp, which is a
// convenience widget that wraps a number of widgets that are commonly required
// for applications that use Material Design.
class SettingsApp extends StatelessWidget {
  const SettingsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-commerce Settings',
      theme: ThemeData(
        iconTheme: IconThemeData(color: Colors.black),
        primarySwatch: Colors.blue,
      ),
      home: const SettingsPage(),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => Practice()),
                );
              },
              icon: Icon(Icons.arrow_back),
            ),
            const Text('Settings'),
          ],
        ),
        centerTitle: true,
      ),

      body: ListView(
        children: <Widget>[
          const SettingSectionHeader(title: 'Account Settings'),
          SettingsTile(
            title: 'Edit Profile',
            subtitle: 'Change your name, email, and password',
            icon: Icons.person_outline,
            onTap: () => _showSnackBar(context),
          ),
          SettingsTile(
            title: 'Shipping & Billing',
            subtitle: 'Manage addresses and payment methods',
            icon: Icons.credit_card,
            onTap: () => _showSnackBar(context),
          ),
          SettingsTile(
            title: 'Order History',
            subtitle: 'View your past and current orders',
            icon: Icons.receipt_long,
            onTap: () => _showSnackBar(context),
          ),

          const SettingSectionHeader(title: 'App Preferences'),
          const NotificationsTile(),
          SettingsTile(
            title: 'Language',
            subtitle: 'English (US)',
            icon: Icons.language,
            onTap: () => _showSnackBar(context),
          ),
          SettingsTile(
            title: 'Privacy Policy',
            subtitle: 'Read our privacy policy',
            icon: Icons.lock_outline,
            onTap: () => _showSnackBar(context),
          ),

          const SettingSectionHeader(title: 'Support'),
          SettingsTile(
            title: 'Help Center',
            subtitle: 'Get help with your questions',
            icon: Icons.help_outline,
            onTap: () => _showSnackBar(context),
          ),
          SettingsTile(
            title: 'Sign Out',
            subtitle: 'Log out of your account',
            icon: Icons.logout,
            onTap: () => _showSnackBar(context),
            textColor: Colors.red,
          ),
        ],
      ),
    );
  }
}

void _showSnackBar(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Action tapped!'),
      duration: Duration(seconds: 1),
    ),
  );
}

class SettingsTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final Color? textColor;

  const SettingsTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: textColor ?? Colors.blue),
      title: Text(title, style: TextStyle(color: textColor)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16.0),
      onTap: onTap,
    );
  }
}

class NotificationsTile extends StatefulWidget {
  const NotificationsTile({super.key});

  @override
  State<NotificationsTile> createState() => _NotificationsTileState();
}

class _NotificationsTileState extends State<NotificationsTile> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: const Text('Notifications'),
      subtitle: const Text(
        'Receive push notifications about orders and promotions',
      ),
      value: _notificationsEnabled,
      onChanged: (bool value) {
        setState(() {
          _notificationsEnabled = value;
        });
        _showSnackBar(context);
      },
      secondary: const Icon(Icons.notifications_none),
      activeThumbColor: Colors.blue,
    );
  }
}

class SettingSectionHeader extends StatelessWidget {
  final String title;

  const SettingSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, left: 16.0, bottom: 8.0),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.blue,
          fontSize: 16.0,
        ),
      ),
    );
  }
}
