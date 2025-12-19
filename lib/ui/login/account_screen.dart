import 'package:elbadla/core/app_color.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  String name = '';
  String email = '';
  String address = '';

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('name') ?? '';
      email = prefs.getString('email') ?? '';
      address = prefs.getString('address') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BacckgriundColor,
      appBar: AppBar(
        backgroundColor: AppColors.BacckgriundColor,
        title: Text(
          'Account',
          style: TextStyle(color: AppColors.texitColor),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.texitColor),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _infoItem('Name', name),
            const SizedBox(height: 20),
            _infoItem('Email', email),
            const SizedBox(height: 20),
            _infoItem('Address', address),
          ],
        ),
      ),
    );
  }

  Widget _infoItem(String title, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.texitColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        '$title: ${value.isEmpty ? 'Not Available' : value}',
        style: TextStyle(
          fontSize: 18,
          color: AppColors.texitColor,
        ),
      ),
    );
  }
}
