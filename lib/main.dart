import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const MultiToolsApp());

const Color kBgColor = Color(0xFF0A0A0A);
const Color kCardColor = Color(0xFF1A1A1A);
const Color kAccentColor = Color(0xFFFF3B3B);
const Color kTextColor = Colors.white;
const Color kSubTextColor = Colors.grey;

class MultiToolsApp extends StatelessWidget {
  const MultiToolsApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multi Tools',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBgColor,
        colorScheme: const ColorScheme.dark(primary: kAccentColor, secondary: kAccentColor, surface: kCardColor),
        appBarTheme: const AppBarTheme(backgroundColor: kBgColor, foregroundColor: kTextColor, elevation: 0),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: kBgColor,
          indicatorColor: kAccentColor.withOpacity(0.2),
          labelTextStyle: MaterialStateProperty.all(const TextStyle(color: kTextColor, fontSize: 12)),
          iconTheme: MaterialStateProperty.all(const IconThemeData(color: kTextColor)),
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [const DashboardScreen(), const ToolsScreen(), const GamesScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home, color: kAccentColor), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.build_outlined), selectedIcon: Icon(Icons.build, color: kAccentColor), label: 'Tools'),
          NavigationDestination(icon: Icon(Icons.sports_esports_outlined), selectedIcon: Icon(Icons.sports_esports, color: kAccentColor), label: 'Games'),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('MULTI TOOLS', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: kTextColor, letterSpacing: 2)),
                      Text('Project By Nanda', style: TextStyle(fontSize: 12, color: kSubTextColor)),
                    ],
                  ),
                  CircleAvatar(backgroundColor: kCardColor, child: IconButton(icon: const Icon(Icons.person, color: kTextColor), onPressed: () {})),
                ],
              ),
              const SizedBox(height: 30),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: kAccentColor.withOpacity(0.3), width: 1),
                  boxShadow: [BoxShadow(color: kAccentColor.withOpacity(0.1), blurRadius: 15, spreadRadius: 2)],
                ),
                child: Row(
                  children: [
                    Container(width: 60, height: 60, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: kAccentColor, width: 2), image: const DecorationImage(image: NetworkImage('https://ui-avatars.com/api/?name=Nanda&background=FF3B3B&color=fff')))),
                    const SizedBox(width: 15),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Welcome, Nanda', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kTextColor)),
                        Text('Flutter Developer', style: TextStyle(fontSize: 14, color: kSubTextColor)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Text('Akses Cepat', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kTextColor)),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: _buildQuickAccess(context, 'Kalkulator', Icons.calculate, const CalcScreen())),
                  const SizedBox(width: 15),
                  Expanded(child: _buildQuickAccess(context, 'Tebak Angka', Icons.videogame_asset, const GuessGameScreen())),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildQuickAccess(BuildContext context, String title, IconData icon, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: kCardColor, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade800)),
        child: Column(children: [Icon(icon, color: kAccentColor, size: 30), const SizedBox(height: 10), Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: kTextColor))]),
      ),
    );
  }
}

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final tools = [
      _Tool('Kalkulator', Icons.calculate, const CalcScreen()),
      _Tool('BMI', Icons.monitor_weight, const BmiScreen()),
      _Tool('Konversi Unit', Icons.swap_horiz, const UnitScreen()),
      _Tool('Stopwatch', Icons.timer, const StopwatchScreen()),
      _Tool('QR Generator', Icons.qr_code, const QrScreen()),
      _Tool('Password', Icons.lock, const PasswordScreen()),
      _Tool('Catatan', Icons.note, const NotesScreen()),
      _Tool('Piano Mini', Icons.piano, const PianoScreen()),
      _Tool('Berat Ideal', Icons.accessibility, const IdealWeightScreen()),
      _Tool('Diskon', Icons.local_offer, const DiscountScreen()),
      _Tool('Bagi Tagihan', Icons.people, const SplitBillScreen()),
      _Tool('Nama Acak', Icons.shuffle, const RandomNameScreen()),
      _Tool('Tic Tac Toe', Icons.grid_3x3, const TicTacToeScreen()),
      _Tool('Kuis Matematika', Icons.timer_outlined, const MathQuizScreen()),
      _Tool('Batu Gunting', Icons.back_hand, const RpsScreen()),
      _Tool('Suwit Jawa', Icons.emoji_people, const SuwitJawaScreen()),
      _Tool('Tebak Warna', Icons.colorize, const ColorGameScreen()),
      _Tool('Tap Cepat', Icons.touch_app, const TapGameScreen()),
      _Tool('Tebak Bom', Icons.dangerous, const TebakBomScreen()),
      _Tool('Memory', Icons.extension, const MemoryGameScreen()),
      _Tool('Kartu Remi', Icons.style, const CardGameScreen()),
      _Tool('Ular Tangga', Icons.casino, const SnakeLadderScreen()),
      _Tool('Pukul Tikus', Icons.sports_mma, const WhackAMoleScreen()),
      _Tool('Simon Says', Icons.color_lens, const SimonSaysScreen()),
      _Tool('Tebak Angka', Icons.videogame_asset, const GuessGameScreen()),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Menu Tools')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: 1.05),
        itemCount: tools.length,
        itemBuilder: (context, i) {
          final t = tools[i];
          return InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => t.screen)),
            child: Container(
              decoration: BoxDecoration(color: kCardColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade800)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: kAccentColor.withOpacity(0.1), shape: BoxShape.circle), child: Icon(t.icon, size: 30, color: kAccentColor)),
                  const SizedBox(height: 12),
                  Text(t.title, style: const TextStyle(fontWeight: FontWeight.w600, color: kTextColor)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final games = [
      _Tool('Tebak Angka', Icons.videogame_asset, const GuessGameScreen()),
      _Tool('Simon Says', Icons.color_lens, const SimonSaysScreen()),
      _Tool('Tebak Bom', Icons.dangerous, const TebakBomScreen()),
      _Tool('Memory', Icons.extension, const MemoryGameScreen()),
      _Tool('Batu Gunting', Icons.back_hand, const RpsScreen()),
      _Tool('Kuis Matematika', Icons.timer_outlined, const MathQuizScreen()),
      _Tool('Tic Tac Toe', Icons.grid_3x3, const TicTacToeScreen()),
      _Tool('Tebak Warna', Icons.colorize, const ColorGameScreen()),
      _Tool('Tap Cepat', Icons.touch_app, const TapGameScreen()),
      _Tool('Suwit Jawa', Icons.emoji_people, const SuwitJawaScreen()),
      _Tool('Ular Tangga', Icons.casino, const SnakeLadderScreen()),
      _Tool('Kartu Remi', Icons.style, const CardGameScreen()),
      _Tool('Pukul Tikus', Icons.sports_mma, const WhackAMoleScreen()),
      ...List.generate(12, (index) => _Tool('Game Ekstra ${index + 1}', Icons.sports_esports, const CalcScreen())),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Menu Games')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: 1.05),
        itemCount: games.length,
        itemBuilder: (context, i) {
          final g = games[i];
          return InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => g.screen)),
            child: Container(
              decoration: BoxDecoration(color: kCardColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade800)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: kAccentColor.withOpacity(0.1), shape: BoxShape.circle), child: Icon(g.icon, size: 30, color: kAccentColor)),
                  const SizedBox(height: 12),
                  Text(g.title, style: const TextStyle(fontWeight: FontWeight.w600, color: kTextColor)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Tool {
  final String title;
  final IconData icon;
  final Widget screen;
  _Tool(this.title, this.icon, this.screen);
}

class CalcScreen extends StatefulWidget {
  const CalcScreen({super.key});
  @override
  State<CalcScreen> createState() => _CalcScreenState();
}
class _CalcScreenState extends State<CalcScreen> {
  String _display = '0'; double _num1 = 0; String _op = ''; bool _newNum = true;
  void _tap(String v) {
    setState(() {
      if (v == 'C') { _display = '0'; _num1 = 0; _op = ''; _newNum = true; }
      else if (v == '⌫') { _display = _display.length > 1 ? _display.substring(0, _display.length - 1) : '0'; }
      else if (v == '=') { _calc(); }
      else if (['+', '-', '×', '÷'].contains(v)) { _num1 = double.tryParse(_display) ?? 0; _op = v; _newNum = true; }
      else { if (_newNum) { _display = v == '.' ? '0.' : v; _newNum = false; } else { if (v == '.' && _display.contains('.')) return; _display += v; } }
    });
  }
  void _calc() {
    final n2 = double.tryParse(_display) ?? 0; double r;
    switch (_op) { case '+': r = _num1 + n2; break; case '-': r = _num1 - n2; break; case '×': r = _num1 * n2; break; case '÷': if (n2 == 0) { _display = 'Error'; _newNum = true; return; } r = _num1 / n2; break; default: return; }
    _display = r.toString().replaceAll(RegExp(r'\.0$'), ''); _op = ''; _newNum = true;
  }
  Widget _btn(String l, {Color? c, Color? tc}) => Expanded(
    child: Padding(
      padding: const EdgeInsets.all(4),
      child: SizedBox(height: 68, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: c ?? kCardColor, foregroundColor: tc ?? kTextColor, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.grey.shade800))), onPressed: () => _tap(l), child: Text(l, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600)))),
    ),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Kalkulator')), body: Column(children: [Expanded(child: Container(alignment: Alignment.bottomRight, padding: const EdgeInsets.all(24), child: FittedBox(child: Text(_display, style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: kTextColor))))), Padding(padding: const EdgeInsets.all(12), child: Column(children: [Row(children: [_btn('C', c: kAccentColor.withOpacity(0.2), tc: kAccentColor), _btn('⌫'), _btn('%'), _btn('÷', c: kAccentColor.withOpacity(0.2), tc: kAccentColor)]), Row(children: [_btn('7'), _btn('8'), _btn('9'), _btn('×', c: kAccentColor.withOpacity(0.2), tc: kAccentColor)]), Row(children: [_btn('4'), _btn('5'), _btn('6'), _btn('-', c: kAccentColor.withOpacity(0.2), tc: kAccentColor)]), Row(children: [_btn('1'), _btn('2'), _btn('3'), _btn('+', c: kAccentColor.withOpacity(0.2), tc: kAccentColor)]), Row(children: [_btn('0'), _btn('.'), _btn('=', c: kAccentColor, tc: Colors.white)])]))]));
  }
}

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});
  @override
  State<BmiScreen> createState() => _BmiScreenState();
}
class _BmiScreenState extends State<BmiScreen> {
  final _h = TextEditingController(); final _w = TextEditingController(); String _r = ''; Color _c = Colors.grey;
  void _hitung() {
    final h = double.tryParse(_h.text); final w = double.tryParse(_w.text);
    if (h == null || w == null || h <= 0 || w <= 0) { setState(() { _r = 'Input tidak valid'; _c = Colors.red; }); return; }
    final b = w / ((h / 100) * (h / 100)); String cat; Color c;
    if (b < 18.5) { cat = 'Kurus'; c = Colors.blue; } else if (b < 25) { cat = 'Normal'; c = Colors.green; } else if (b < 30) { cat = 'Gemuk'; c = Colors.orange; } else { cat = 'Obesitas'; c = Colors.red; }
    setState(() { _r = '${b.toStringAsFixed(1)} - $cat'; _c = c; });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('BMI')), body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [TextField(controller: _h, keyboardType: TextInputType.number, style: const TextStyle(color: kTextColor), decoration: const InputDecoration(labelText: 'Tinggi (cm)', labelStyle: TextStyle(color: kSubTextColor), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)))), const SizedBox(height: 16), TextField(controller: _w, keyboardType: TextInputType.number, style: const TextStyle(color: kTextColor), decoration: const InputDecoration(labelText: 'Berat (kg)', labelStyle: TextStyle(color: kSubTextColor), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)))), const SizedBox(height: 24), SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: kAccentColor, foregroundColor: Colors.white), onPressed: _hitung, child: const Text('Hitung'))), const SizedBox(height: 30), Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: kCardColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: _c, width: 2)), child: Text(_r.isEmpty ? '-' : _r, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: _c)))])));
  }
}

class UnitScreen extends StatefulWidget {
  const UnitScreen({super.key});
  @override
  State<UnitScreen> createState() => _UnitScreenState();
}
class _UnitScreenState extends State<UnitScreen> {
  final _ctrl = TextEditingController(); String _cat = 'Panjang'; String _from = 'Meter'; String _to = 'Kilometer'; String _r = '';
  final Map<String, Map<String, double>> _u = { 'Panjang': {'Meter': 1, 'Kilometer': 1000, 'Centimeter': 0.01, 'Milimeter': 0.001}, 'Berat': {'Kilogram': 1, 'Gram': 0.001, 'Ton': 1000, 'Pon': 0.453592}, 'Suhu': {'Celsius': 1, 'Fahrenheit': 1, 'Kelvin': 1}, };
  void _conv() {
    final v = double.tryParse(_ctrl.text); if (v == null) { setState(() => _r = '-'); return; }
    double res;
    if (_cat == 'Suhu') { if (_from == 'Celsius' && _to == 'Fahrenheit') res = v * 9 / 5 + 32; else if (_from == 'Celsius' && _to == 'Kelvin') res = v + 273.15; else if (_from == 'Fahrenheit' && _to == 'Celsius') res = (v - 32) * 5 / 9; else if (_from == 'Fahrenheit' && _to == 'Kelvin') res = (v - 32) * 5 / 9 + 273.15; else if (_from == 'Kelvin' && _to == 'Celsius') res = v - 273.15; else if (_from == 'Kelvin' && _to == 'Fahrenheit') res = (v - 273.15) * 9 / 5 + 32; else res = v; }
    else { res = v * _u[_cat]![_from]! / _u[_cat]![_to]!; }
    setState(() => _r = res.toStringAsFixed(4));
  }
  @override
  Widget build(BuildContext context) {
    final units = _u[_cat]!.keys.toList(); if (!units.contains(_from)) _from = units.first; if (!units.contains(_to)) _to = units.length > 1 ? units[1] : units.first;
    return Scaffold(appBar: AppBar(title: const Text('Konversi Unit')), body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [DropdownButtonFormField<String>(value: _cat, dropdownColor: kCardColor, style: const TextStyle(color: kTextColor), decoration: const InputDecoration(labelText: 'Kategori', labelStyle: TextStyle(color: kSubTextColor), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey))), items: _u.keys.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(color: kTextColor)))).toList(), onChanged: (v) => setState(() { _cat = v!; _r = ''; })), const SizedBox(height: 16), TextField(controller: _ctrl, keyboardType: TextInputType.number, style: const TextStyle(color: kTextColor), decoration: const InputDecoration(labelText: 'Nilai', labelStyle: TextStyle(color: kSubTextColor), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey))), onChanged: (_) => _conv()), const SizedBox(height: 16), Row(children: [Expanded(child: DropdownButtonFormField<String>(value: _from, dropdownColor: kCardColor, style: const TextStyle(color: kTextColor), decoration: const InputDecoration(labelT
