import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() => runApp(const InfoWiseApp());

class InfoWiseApp extends StatelessWidget {
  const InfoWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'InfoWise',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7F7F4),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4F46E5),
          surface: const Color(0xFFF7F7F4),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 10.0.2.2 connects Android Emulator to Windows localhost
  final String _baseUrl = 'http://10.0.2.2:8000';
  String _statusText = 'Not checked yet';
  bool _checking = false;
  bool _connected = false;

  Future<void> _checkBackend() async {
    setState(() => _checking = true);
    try {
      final res = await http.get(Uri.parse('$_baseUrl/health'));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        setState(() {
          _connected = true;
          _statusText = 'Live • Tesseract ${data['tesseract_version']}';
        });
      } else {
        setState(() {
          _connected = false;
          _statusText = 'Server error: ${res.statusCode}';
        });
      }
    } catch (_) {
      setState(() {
        _connected = false;
        _statusText = 'Start FastAPI on port 8000';
      });
    } finally {
      setState(() => _checking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('INFOWISE WORKSPACE',
                        style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF4F46E5))),
                    SizedBox(height: 2),
                    Text('Hi, Shazmina',
                        style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF141824))),
                  ],
                ),
                const CircleAvatar(
                  backgroundColor: Color(0xFF0F172A),
                  child: Icon(Icons.notifications_none, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Hero Next-Deadline Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('NEXT CONFIRMED DEADLINE',
                          style: TextStyle(
                              color: Colors.white60,
                              fontSize: 11,
                              letterSpacing: 1.0)),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4F46E5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text('9 days left',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text('Pay electricity bill',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text('Lumen Power Co. • Rs. 8,450 • Due 28 Nov 2026',
                      style: TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Quick Input Pill Bar
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  _QuickAction(icon: Icons.camera_alt_outlined, label: 'Scan'),
                  _QuickAction(icon: Icons.image_outlined, label: 'Gallery'),
                  _QuickAction(icon: Icons.picture_as_pdf_outlined, label: 'PDF'),
                  _QuickAction(icon: Icons.text_fields, label: 'Paste'),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // HITL Review Highlight Card
            const Text('WAITING FOR YOUR REVIEW',
                style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF6B7280))),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFF59E0B), width: 1.4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Lumen Power Co. Bill',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Color(0xFF141824))),
                      _Badge(
                        text: 'Needs check',
                        bg: const Color(0xFFFEF3C7),
                        fg: const Color(0xFFB45309),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'Source: "Pay by 28/11/26 ... disconnection after 12/12/26" (2 dates found)',
                      style: TextStyle(fontSize: 12, color: Color(0xFF4B5563)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // Recent Categorized Documents
            const Text('RECENT DOCUMENTS',
                style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF6B7280))),
            const SizedBox(height: 8),
            const _DocTile(
              title: 'Open Day Announcement',
              subtitle: 'University • Register by 27 Nov',
              category: 'Notice',
              bg: Color(0xFFDBEAFE),
              fg: Color(0xFF1D4ED8),
            ),
            const _DocTile(
              title: 'Weekend Sale Flyer',
              subtitle: 'Offer valid until 22 Nov',
              category: 'Ad',
              bg: Color(0xFFFCE7F3),
              fg: Color(0xFFBE185D),
            ),
            const _DocTile(
              title: 'Quarterly Progress Report',
              subtitle: 'Department of Computing',
              category: 'Report',
              bg: Color(0xFFD1FAE5),
              fg: Color(0xFF047857),
            ),
            const SizedBox(height: 18),

            // Backend Connection Test Card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Row(
                children: [
                  Icon(
                    _connected ? Icons.check_circle : Icons.cloud_outlined,
                    color: _connected
                        ? const Color(0xFF059669)
                        : const Color(0xFF4F46E5),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(_statusText,
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w500)),
                  ),
                  TextButton(
                    onPressed: _checking ? null : _checkBackend,
                    child: Text(_checking ? 'Checking...' : 'Test Link'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  const _QuickAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: const Color(0xFF0F172A), size: 22),
        const SizedBox(height: 4),
        Text(label,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF374151))),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;
  const _Badge({required this.text, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text,
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg)),
    );
  }
}

class _DocTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String category;
  final Color bg;
  final Color fg;
  const _DocTile({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Color(0xFF141824))),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF6B7280))),
              ],
            ),
          ),
          _Badge(text: category, bg: bg, fg: fg),
        ],
      ),
    );
  }
}