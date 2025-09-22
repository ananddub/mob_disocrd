import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class AboutServerScreen extends StatelessWidget {
  const AboutServerScreen({Key? key}) : super(key: key);
  void onClickForeMe(BuildContext context) {
    context.push(AppRoute.serverSetup);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DiscordTheme.backgroundDarker,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Tell Us More About Your Server',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'In order to help you with your setup, is your new server for just a few friends or a larger community?',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[400], fontSize: 16),
            ),
            const SizedBox(height: 24),
            _buildOptionCard(
              icon: Icons.public,
              title: 'For a club or community',
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => onClickForeMe(context),
              child: _buildOptionCard(
                icon: Icons.person,
                title: 'For me and my friends',
              ),
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () {},
              child: Text(
                'Not sure? You can skip this question for now.',
                style: TextStyle(color: Colors.blue[400], fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard({required IconData icon, required String title}) {
    return Card(
      color: const Color(0xFF2F3136),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white,
          size: 16,
        ),
      ),
    );
  }
}
