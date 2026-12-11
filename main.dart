import 'package:flutter/material.dart';

void main() => runApp(const TopTubeApp());

class TopTubeApp extends StatelessWidget {
  const TopTubeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'TOP TUBE',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF050505),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFFFC928),
            brightness: Brightness.dark,
          ),
        ),
        home: const WelcomeScreen(),
      );
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool hindi = false;
  final phone = TextEditingController();
  String code = '+91';

  @override
  void dispose() {
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFFFC928);
    final hi = hindi;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: OutlinedButton(
                  onPressed: () => setState(() => hindi = !hindi),
                  child: Text(hi ? 'हिन्दी | EN' : 'EN | हिन्दी',
                      style: const TextStyle(color: gold)),
                ),
              ),
              const SizedBox(height: 28),
              const Icon(Icons.play_circle_fill, color: gold, size: 100),
              const SizedBox(height: 8),
              const Text('TOP TUBE',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                      color: gold)),
              const SizedBox(height: 28),
              Text(hi ? 'TOP TUBE में आपका स्वागत है' : 'Welcome to TOP TUBE',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(hi ? 'बनाएं • जुड़ें • लाइव आएं' : 'Create • Connect • Go Live',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 36),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF171717),
                  border: Border.all(color: gold),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(children: [
                  DropdownButton<String>(
                    value: code,
                    dropdownColor: const Color(0xFF222222),
                    items: ['+91', '+880', '+1', '+44', '+971', '+61']
                        .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                        .toList(),
                    onChanged: (v) => setState(() => code = v ?? '+91'),
                  ),
                  Expanded(
                    child: TextField(
                      controller: phone,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: hi ? 'मोबाइल नंबर' : 'Mobile number',
                      ),
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 56,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: gold,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () => _notice(
                      context,
                      hi ? 'OTP लॉगिन अभी जोड़ा नहीं गया है।' :
                      'OTP login is not connected yet.'),
                  child: Text(hi ? 'OTP से जारी रखें' : 'Continue with OTP'),
                ),
              ),
              const SizedBox(height: 18),
              const Row(children: [
                Expanded(child: Divider(color: gold)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text('OR', style: TextStyle(color: gold)),
                ),
                Expanded(child: Divider(color: gold)),
              ]),
              const SizedBox(height: 18),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(54),
                  side: const BorderSide(color: gold),
                ),
                onPressed: () => _notice(
                    context,
                    hi ? 'Google लॉगिन अभी जोड़ा नहीं गया है।' :
                    'Google sign-in is not connected yet.'),
                icon: const Icon(Icons.g_mobiledata, color: gold, size: 30),
                label: Text(hi ? 'Google से जारी रखें' : 'Continue with Google'),
              ),
              const SizedBox(height: 28),
              Text(
                hi
                    ? 'जारी रखने पर आप सेवा की शर्तों और गोपनीयता नीति से सहमत हैं।'
                    : 'By continuing, you agree to our Terms of Service and Privacy Policy.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white54, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _notice(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
