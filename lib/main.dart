import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const MultiToolsApp());

class MultiToolsApp extends StatelessWidget {
  const MultiToolsApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multi Tools',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark, // Mengaktifkan Dark Mode
        scaffoldBackgroundColor: const Color(0xFF121212), // Latar belakang hitam pekat
        colorScheme: const ColorScheme.dark(
          primary: Colors.white,
          secondary: Colors.grey,
          surface: Color(0xFF1E1E1E), // Warna kartu abu-abu gelap
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF121212),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFF1E1E1E),
          indicatorColor: Colors.grey.shade800,
          labelTextStyle: MaterialStateProperty.all(const TextStyle(color: Colors.white)),
          iconTheme: MaterialStateProperty.all(const IconThemeData(color: Colors.white)),
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

// ==================== NAVIGASI UTAMA ====================
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const DashboardScreen(),
    const ToolsScreen(),
    const GamesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.build_outlined), selectedIcon: Icon(Icons.build), label: 'Tools'),
          NavigationDestination(icon: Icon(Icons.sports_esports_outlined), selectedIcon: Icon(Icons.sports_esports), label: 'Games'),
        ],
      ),
    );
  }
}

// ==================== DASHBOARD (HOME) ====================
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
              const Text('Halo, Selamat Datang! 👋', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 5),
              const Text('Selamat datang di aplikasi Multi Tools.', style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 30),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2C2C2C), Color(0xFF424242)], // Gradien Hitam ke Abu Gelap
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade800, width: 1),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 15, offset: const Offset(0, 8))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(children: [Icon(Icons.code, color: Colors.white, size: 30), SizedBox(width: 10), Text('Powered by', style: TextStyle(color: Colors.white70, fontSize: 16))]),
                    const SizedBox(height: 10),
                    const Text('NANDA', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 2)),
                    const SizedBox(height: 5),
                    Text('Flutter Developer', style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Text('Akses Cepat', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: _buildQuickAccess(context, 'Kalkulator', Icons.calculate, Colors.white, const CalcScreen())),
                  const SizedBox(width: 15),
                  Expanded(child: _buildQuickAccess(context, 'Tebak Angka', Icons.videogame_asset, Colors.white, const GuessGameScreen())),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickAccess(BuildContext context, String title, IconData icon, Color color, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E), // Kartu warna gelap
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade800, width: 1),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.grey.shade800, shape: BoxShape.circle),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}

// ==================== MENU TOOLS ====================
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
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade800, width: 1),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: Colors.grey.shade800, shape: BoxShape.circle),
                    child: Icon(t.icon, size: 30, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(t.title, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==================== MENU GAMES ====================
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
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade800, width: 1),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: Colors.grey.shade800, shape: BoxShape.circle),
                    child: Icon(g.icon, size: 30, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(g.title, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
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

// ==================== SEMUA FITUR & GAME (PANJANG) ====================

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
      else {
        if (_newNum) { _display = v == '.' ? '0.' : v; _newNum = false; }
        else { if (v == '.' && _display.contains('.')) return; _display += v; }
      }
    });
  }

  void _calc() {
    final n2 = double.tryParse(_display) ?? 0; double r;
    switch (_op) {
      case '+': r = _num1 + n2; break; case '-': r = _num1 - n2; break; case '×': r = _num1 * n2; break;
      case '÷': if (n2 == 0) { _display = 'Error'; _newNum = true; return; } r = _num1 / n2; break;
      default: return;
    }
    _display = r.toString().replaceAll(RegExp(r'\.0$'), ''); _op = ''; _newNum = true;
  }

  Widget _btn(String l, {Color? c, Color? tc}) => Expanded(
    child: Padding(
      padding: const EdgeInsets.all(4),
      child: SizedBox(
        height: 68,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: c ?? const Color(0xFF1E1E1E),
            foregroundColor: tc ?? Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.grey.shade800)),
          ),
          onPressed: () => _tap(l), child: Text(l, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kalkulator')),
      body: Column(
        children: [
          Expanded(child: Container(alignment: Alignment.bottomRight, padding: const EdgeInsets.all(24), child: FittedBox(child: Text(_display, style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.white))))),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: [
              Row(children: [_btn('C', c: Colors.red.shade900, tc: Colors.white), _btn('⌫'), _btn('%'), _btn('÷')]),
              Row(children: [_btn('7'), _btn('8'), _btn('9'), _btn('×')]),
              Row(children: [_btn('4'), _btn('5'), _btn('6'), _btn('-')]),
              Row(children: [_btn('1'), _btn('2'), _btn('3'), _btn('+')]),
              Row(children: [_btn('0'), _btn('.'), _btn('=', c: Colors.white, tc: Colors.black)]),
            ]),
          ),
        ],
      ),
    );
  }
}

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});
  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  final _h = TextEditingController(); final _w = TextEditingController();
  String _r = ''; Color _c = Colors.grey;

  void _hitung() {
    final h = double.tryParse(_h.text); final w = double.tryParse(_w.text);
    if (h == null || w == null || h <= 0 || w <= 0) { setState(() { _r = 'Input tidak valid'; _c = Colors.red; }); return; }
    final b = w / ((h / 100) * (h / 100)); String cat; Color c;
    if (b < 18.5) { cat = 'Kurus'; c = Colors.blue; } else if (b < 25) { cat = 'Normal'; c = Colors.green; } else if (b < 30) { cat = 'Gemuk'; c = Colors.orange; } else { cat = 'Obesitas'; c = Colors.red; }
    setState(() { _r = '${b.toStringAsFixed(1)} - $cat'; _c = c; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          TextField(controller: _h, keyboardType: TextInputType.number, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Tinggi (cm)', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)))),
          const SizedBox(height: 16),
          TextField(controller: _w, keyboardType: TextInputType.number, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Berat (kg)', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)))),
          const SizedBox(height: 24),
          SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _hitung, child: const Text('Hitung'))),
          const SizedBox(height: 30),
          Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: Colors.grey.shade900, borderRadius: BorderRadius.circular(20), border: Border.all(color: _c, width: 2)), child: Text(_r.isEmpty ? '-' : _r, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: _c))),
        ]),
      ),
    );
  }
}

class UnitScreen extends StatefulWidget {
  const UnitScreen({super.key});
  @override
  State<UnitScreen> createState() => _UnitScreenState();
}

class _UnitScreenState extends State<UnitScreen> {
  final _ctrl = TextEditingController(); String _cat = 'Panjang'; String _from = 'Meter'; String _to = 'Kilometer'; String _r = '';

  final Map<String, Map<String, double>> _u = {
    'Panjang': {'Meter': 1, 'Kilometer': 1000, 'Centimeter': 0.01, 'Milimeter': 0.001},
    'Berat': {'Kilogram': 1, 'Gram': 0.001, 'Ton': 1000, 'Pon': 0.453592},
    'Suhu': {'Celsius': 1, 'Fahrenheit': 1, 'Kelvin': 1},
  };

  void _conv() {
    final v = double.tryParse(_ctrl.text); if (v == null) { setState(() => _r = '-'); return; }
    double res;
    if (_cat == 'Suhu') {
      if (_from == 'Celsius' && _to == 'Fahrenheit') res = v * 9 / 5 + 32;
      else if (_from == 'Celsius' && _to == 'Kelvin') res = v + 273.15;
      else if (_from == 'Fahrenheit' && _to == 'Celsius') res = (v - 32) * 5 / 9;
      else if (_from == 'Fahrenheit' && _to == 'Kelvin') res = (v - 32) * 5 / 9 + 273.15;
      else if (_from == 'Kelvin' && _to == 'Celsius') res = v - 273.15;
      else if (_from == 'Kelvin' && _to == 'Fahrenheit') res = (v - 273.15) * 9 / 5 + 32;
      else res = v;
    } else { res = v * _u[_cat]![_from]! / _u[_cat]![_to]!; }
    setState(() => _r = res.toStringAsFixed(4));
  }

  @override
  Widget build(BuildContext context) {
    final units = _u[_cat]!.keys.toList();
    if (!units.contains(_from)) _from = units.first;
    if (!units.contains(_to)) _to = units.length > 1 ? units[1] : units.first;
    return Scaffold(
      appBar: AppBar(title: const Text('Konversi Unit')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          DropdownButtonFormField<String>(
            value: _cat, dropdownColor: const Color(0xFF1E1E1E), style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(labelText: 'Kategori', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey))),
            items: _u.keys.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(color: Colors.white)))).toList(), onChanged: (v) => setState(() { _cat = v!; _r = ''; })),
          const SizedBox(height: 16),
          TextField(controller: _ctrl, keyboardType: TextInputType.number, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Nilai', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey))), onChanged: (_) => _conv()),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: DropdownButtonFormField<String>(
              value: _from, dropdownColor: const Color(0xFF1E1E1E), style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(labelText: 'Dari', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey))),
              items: units.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(color: Colors.white)))).toList(), onChanged: (v) => setState(() { _from = v!; _conv(); }))),
            const SizedBox(width: 10),
            Expanded(child: DropdownButtonFormField<String>(
              value: _to, dropdownColor: const Color(0xFF1E1E1E), style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(labelText: 'Ke', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey))),
              items: units.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(color: Colors.white)))).toList(), onChanged: (v) => setState(() { _to = v!; _conv(); }))),
          ]),
          const SizedBox(height: 24),
          Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.grey.shade900, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade800)), child: Text(_r.isEmpty ? '-' : _r, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white))),
        ]),
      ),
    );
  }
}

class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});
  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> {
  final Stopwatch _sw = Stopwatch(); Timer? _t;

  void _toggle() {
    if (_sw.isRunning) { _sw.stop(); _t?.cancel(); } else { _sw.start(); _t = Timer.periodic(const Duration(milliseconds: 50), (_) => setState(() {})); }
    setState(() {});
  }

  void _reset() { _sw.reset(); _sw.stop(); _t?.cancel(); setState(() {}); }

  String _fmt(int ms) {
    final m = (ms ~/ 60000).toString().padLeft(2, '0'); final s = ((ms % 60000) ~/ 1000).toString().padLeft(2, '0'); final c = ((ms % 1000) ~/ 10).toString().padLeft(2, '0'); return '$m:$s.$c';
  }

  @override
  void dispose() { _t?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stopwatch')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(padding: const EdgeInsets.all(40), decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF1E1E1E), border: Border.all(color: Colors.grey.shade800, width: 3)), child: Text(_fmt(_sw.elapsedMilliseconds), style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white))),
            const SizedBox(height: 40),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              ElevatedButton.icon(style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16), backgroundColor: _sw.isRunning ? Colors.red.shade900 : Colors.white, foregroundColor: _sw.isRunning ? Colors.white : Colors.black), onPressed: _toggle, icon: Icon(_sw.isRunning ? Icons.pause : Icons.play_arrow), label: Text(_sw.isRunning ? 'Stop' : 'Mulai')),
              const SizedBox(width: 16),
              ElevatedButton.icon(style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16), backgroundColor: Colors.grey.shade800, foregroundColor: Colors.white), onPressed: _reset, icon: const Icon(Icons.refresh), label: const Text('Reset')),
            ]),
          ],
        ),
      ),
    );
  }
}

class QrScreen extends StatefulWidget {
  const QrScreen({super.key});
  @override
  State<QrScreen> createState() => _QrScreenState();
}

class _QrScreenState extends State<QrScreen> {
  final _c = TextEditingController(); String _d = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QR Generator')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          TextField(controller: _c, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Teks / URL', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey))), onChanged: (v) => setState(() => _d = v)),
          const SizedBox(height: 30),
          if (_d.isNotEmpty) Container(padding: const EdgeInsets.all(20), color: Colors.white, child: QrImageView(data: _d, version: QrVersions.auto, size: 250)) else Container(width: 250, height: 250, decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.qr_code, size: 80, color: Colors.grey)),
        ]),
      ),
    );
  }
}

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key});
  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  String _p = ''; double _len = 16; bool _up = true, _low = true, _num = true, _sym = true;

  void _gen() {
    String c = '';
    if (_up) c += 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    if (_low) c += 'abcdefghijklmnopqrstuvwxyz';
    if (_num) c += '0123456789';
    if (_sym) c += '!@#\$%^&*()_+-=[]{}|;:,.<>?';
    if (c.isEmpty) { setState(() => _p = 'Pilih minimal 1 opsi'); return; }
    final r = Random.secure();
    setState(() => _p = List.generate(_len.toInt(), (_) => c[r.nextInt(c.length)]).join());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Password Generator')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade800)), child: SelectableText(_p.isEmpty ? 'Klik Generate' : _p, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'monospace', color: Colors.white), textAlign: TextAlign.center)),
          const SizedBox(height: 20),
          Row(children: [Text('Panjang: ${_len.toInt()}', style: const TextStyle(color: Colors.white)), Expanded(child: Slider(value: _len, min: 6, max: 32, divisions: 26, activeColor: Colors.white, onChanged: (v) => setState(() => _len = v)))]),
          CheckboxListTile(title: const Text('Huruf Besar', style: TextStyle(color: Colors.white)), value: _up, onChanged: (v) => setState(() => _up = v!), activeColor: Colors.white, checkColor: Colors.black),
          CheckboxListTile(title: const Text('Huruf Kecil', style: TextStyle(color: Colors.white)), value: _low, onChanged: (v) => setState(() => _low = v!), activeColor: Colors.white, checkColor: Colors.black),
          CheckboxListTile(title: const Text('Angka', style: TextStyle(color: Colors.white)), value: _num, onChanged: (v) => setState(() => _num = v!), activeColor: Colors.white, checkColor: Colors.black),
          CheckboxListTile(title: const Text('Simbol', style: TextStyle(color: Colors.white)), value: _sym, onChanged: (v) => setState(() => _sym = v!), activeColor: Colors.white, checkColor: Colors.black),
          const SizedBox(height: 16),
          SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _gen, child: const Text('Generate'))),
        ]),
      ),
    );
  }
}

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});
  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<Map<String, String>> _notes = [];

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString('notes');
    if (raw != null) { final l = jsonDecode(raw) as List; setState(() => _notes = l.map((e) => Map<String, String>.from(e)).toList()); }
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance(); await p.setString('notes', jsonEncode(_notes));
  }

  void _add() async {
    final tc = TextEditingController(); final cc = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Catatan Baru', style: TextStyle(color: Colors.white)),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: tc, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Judul', labelStyle: TextStyle(color: Colors.grey))),
          const SizedBox(height: 10),
          TextField(controller: cc, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Isi', labelStyle: TextStyle(color: Colors.grey)), maxLines: 3),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal', style: TextStyle(color: Colors.grey))),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: () => Navigator.pop(ctx, true), child: const Text('Simpan')),
        ],
      ),
    );
    if (ok == true && tc.text.isNotEmpty) { setState(() => _notes.add({'title': tc.text, 'content': cc.text})); await _save(); }
  }

  void _del(int i) async { setState(() => _notes.removeAt(i)); await _save(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catatan')),
      body: _notes.isEmpty ? const Center(child: Text('Belum ada catatan', style: TextStyle(color: Colors.grey))) : ListView.builder(
        padding: const EdgeInsets.all(16), itemCount: _notes.length,
        itemBuilder: (_, i) => Card(
          color: const Color(0xFF1E1E1E),
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.note, color: Colors.white),
            title: Text(_notes[i]['title']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            subtitle: Text(_notes[i]['content']!, style: const TextStyle(color: Colors.grey)),
            trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => _del(i)),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(backgroundColor: Colors.white, foregroundColor: Colors.black, onPressed: _add, child: const Icon(Icons.add)),
    );
  }
}

class GuessGameScreen extends StatefulWidget {
  const GuessGameScreen({super.key});
  @override
  State<GuessGameScreen> createState() => _GuessGameScreenState();
}

class _GuessGameScreenState extends State<GuessGameScreen> {
  int _target = Random().nextInt(100) + 1; final _ctrl = TextEditingController();
  String _msg = 'Tebak angka 1 - 100'; Color _color = Colors.white; int _attempts = 0; bool _isWin = false;

  void _check() {
    final guess = int.tryParse(_ctrl.text); if (guess == null) return;
    setState(() {
      _attempts++;
      if (guess == _target) { _msg = 'BENAR! Angkanya $_target.\nKamu menebak $_attempts kali.'; _color = Colors.green; _isWin = true; }
      else if (guess < _target) { _msg = 'Terlalu KECIL! (Tebakan ke-$_attempts)'; _color = Colors.orange; }
      else { _msg = 'Terlalu BESAR! (Tebakan ke-$_attempts)'; _color = Colors.red; }
      _ctrl.clear();
    });
  }

  void _reset() {
    setState(() { _target = Random().nextInt(100) + 1; _msg = 'Tebak angka 1 - 100'; _color = Colors.white; _attempts = 0; _isWin = false; _ctrl.clear(); });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tebak Angka')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(_isWin ? Icons.emoji_events : Icons.help_outline, size: 80, color: _isWin ? Colors.amber : Colors.grey),
            const SizedBox(height: 20),
            Text(_msg, textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _color)),
            const SizedBox(height: 30),
            if (!_isWin) ...[
              TextField(controller: _ctrl, keyboardType: TextInputType.number, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 24), decoration: const InputDecoration(hintText: 'Masukkan angka', hintStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey))), onSubmitted: (_) => _check()),
              const SizedBox(height: 16),
              SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _check, child: const Text('TEBAK'))),
            ],
            const SizedBox(height: 16),
            TextButton.icon(onPressed: _reset, icon: const Icon(Icons.refresh, color: Colors.white), label: const Text('Main Lagi', style: TextStyle(color: Colors.white))),
          ],
        ),
      ),
    );
  }
}

class SimonSaysScreen extends StatefulWidget {
  const SimonSaysScreen({super.key});
  @override
  State<SimonSaysScreen> createState() => _SimonSaysScreenState();
}

class _SimonSaysScreenState extends State<SimonSaysScreen> {
  List<int> _sequence = []; List<int> _userSequence = []; int _activeColor = -1; bool _isPlaying = false; bool _isGameOver = false; int _level = 0;
  final List<Color> _colors = [Colors.red.shade900, Colors.green.shade900, Colors.blue.shade900, Colors.yellow.shade900];

  void _startGame() { setState(() { _sequence.clear(); _userSequence.clear(); _isGameOver = false; _level = 1; _isPlaying = true; }); _nextSequence(); }
  void _nextSequence() { _sequence.add(Random().nextInt(4)); _playSequence(); }

  Future<void> _playSequence() async {
    setState(() => _userSequence.clear());
    for (int i = 0; i < _sequence.length; i++) {
      await Future.delayed(const Duration(milliseconds: 400));
      if (mounted) setState(() => _activeColor = _sequence[i]);
      await Future.delayed(const Duration(milliseconds: 400));
      if (mounted) setState(() => _activeColor = -1);
    }
    setState(() => _isPlaying = false);
  }

  void _handleTap(int index) {
    if (_isPlaying || _isGameOver) return;
    setState(() { _activeColor = index; _userSequence.add(index); });
    Future.delayed(const Duration(milliseconds: 200), () { if (mounted) setState(() => _activeColor = -1); });
    final currentIndex = _userSequence.length - 1;
    if (_userSequence[currentIndex] != _sequence[currentIndex]) { setState(() { _isGameOver = true; _isPlaying = false; }); return; }
    if (_userSequence.length == _sequence.length) { setState(() { _level++; _isPlaying = true; }); Future.delayed(const Duration(milliseconds: 800), () { if (mounted) _nextSequence(); }); }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simon Says')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(_isGameOver ? 'GAME OVER' : 'Level: $_level', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _isGameOver ? Colors.red : Colors.white)),
          const SizedBox(height: 20),
          if (_isGameOver || _level == 0) ...[
            ElevatedButton(style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20), backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _startGame, child: Text(_level == 0 ? 'MULAI' : 'MAIN LAGI', style: const TextStyle(fontSize: 20))),
          ] else ...[ Text(_isPlaying ? 'Tunggu...' : 'Giliranmu!', style: const TextStyle(fontSize: 18, color: Colors.grey)) ],
          const SizedBox(height: 40),
          SizedBox(width: 300, height: 300,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10), itemCount: 4,
              itemBuilder: (context, i) {
                final isActive = _activeColor == i;
                return GestureDetector(onTap: () => _handleTap(i), child: AnimatedContainer(duration: const Duration(milliseconds: 100), decoration: BoxDecoration(color: isActive ? _colors[i] : _colors[i].withOpacity(0.3), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade800), boxShadow: isActive ? [BoxShadow(color: _colors[i], blurRadius: 20, spreadRadius: 5)] : [])));
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TebakBomScreen extends StatefulWidget {
  const TebakBomScreen({super.key});
  @override
  State<TebakBomScreen> createState() => _TebakBomScreenState();
}

class _TebakBomScreenState extends State<TebakBomScreen> {
  List<bool> _boxes = []; List<bool> _opened = []; bool _gameOver = false; int _score = 0;

  @override
  void initState() { super.initState(); _initGame(); }

  void _initGame() {
    _boxes = List.generate(9, (_) => false); _opened = List.generate(9, (_) => false);
    List<int> indices = List.generate(9, (i) => i)..shuffle();
    _boxes[indices[0]] = true; _boxes[indices[1]] = true;
    _gameOver = false; _score = 0;
  }

  void _tapBox(int i) {
    if (_opened[i] || _gameOver) return;
    setState(() { _opened[i] = true; if (_boxes[i]) { _gameOver = true; } else { _score += 10; } });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tebak Bom')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(_gameOver ? 'BOOM! Kamu Kena Bom 💣' : 'Skor: $_score', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _gameOver ? Colors.red : Colors.green)),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10), itemCount: 9,
                itemBuilder: (context, i) {
                  bool isOpened = _opened[i]; bool isBomb = _boxes[i];
                  Widget icon = const SizedBox(); Color bgColor = const Color(0xFF1E1E1E);
                  if (isOpened) { if (isBomb) { icon = const Icon(Icons.dangerous, color: Colors.red, size: 50); bgColor = Colors.red.shade900; } else { icon = const Icon(Icons.diamond, color: Colors.blue, size: 50); bgColor = Colors.blue.shade900; } }
                  return GestureDetector(onTap: () => _tapBox(i), child: Container(decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade800)), child: Center(child: icon)));
                },
              ),
            ),
            const SizedBox(height: 20),
            if (_gameOver) ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: () => setState(() => _initGame()), child: const Text('Main Lagi')),
          ],
        ),
      ),
    );
  }
}

class MemoryGameScreen extends StatefulWidget {
  const MemoryGameScreen({super.key});
  @override
  State<MemoryGameScreen> createState() => _MemoryGameScreenState();
}

class _MemoryGameScreenState extends State<MemoryGameScreen> {
  final List<IconData> _icons = [Icons.pets, Icons.star, Icons.favorite, Icons.sports_esports, Icons.icecream, Icons.music_note];
  late List<IconData> _cards; late List<bool> _revealed; int _firstCard = -1; int _secondCard = -1; int _matched = 0; int _moves = 0; bool _isChecking = false;

  @override
  void initState() { super.initState(); _initGame(); }

  void _initGame() { _cards = [..._icons, ..._icons]..shuffle(); _revealed = List.generate(12, (_) => false); _firstCard = -1; _secondCard = -1; _matched = 0; _moves = 0; _isChecking = false; }

  void _handleTap(int i) {
    if (_revealed[i] || _isChecking) return;
    setState(() { _revealed[i] = true; if (_firstCard == -1) { _firstCard = i; } else { _secondCard = i; _moves++; _checkMatch(); } });
  }

  void _checkMatch() {
    if (_cards[_firstCard] == _cards[_secondCard]) { setState(() { _matched++; _firstCard = -1; _secondCard = -1; }); }
    else { _isChecking = true; Future.delayed(const Duration(milliseconds: 800), () { if (mounted) { setState(() { _revealed[_firstCard] = false; _revealed[_secondCard] = false; _firstCard = -1; _secondCard = -1; _isChecking = false; }); } }); }
  }

  @override
  Widget build(BuildContext context) {
    bool isWin = _matched == 6;
    return Scaffold(
      appBar: AppBar(title: const Text('Memory Game')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Gerakan: $_moves', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)), if (isWin) const Text('MENANG! 🎉', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green))]),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10), itemCount: 12,
                itemBuilder: (context, i) {
                  return GestureDetector(
                    onTap: () => _handleTap(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300), decoration: BoxDecoration(color: _revealed[i] ? Colors.white : const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade800), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 5, offset: const Offset(0, 3))]),
                      child: Center(child: _revealed[i] ? Icon(_cards[i], size: 40, color: Colors.black) : const Icon(Icons.question_mark, color: Colors.grey, size: 40)),
                    ),
                  );
                },
              ),
            ),
            if (isWin) ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _initGame, child: const Text('Main Lagi')),
          ],
        ),
      ),
    );
  }
}

class PianoScreen extends StatefulWidget {
  const PianoScreen({super.key});
  @override
  State<PianoScreen> createState() => _PianoScreenState();
}

class _PianoScreenState extends State<PianoScreen> {
  final List<int> _notes = [261, 293, 329, 349, 392, 440, 493, 523]; final List<String> _labels = ['Do', 'Re', 'Mi', 'Fa', 'Sol', 'La', 'Si', 'Do'];
  void _playSound(int frequency) async { HapticFeedback.mediumImpact(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Piano Mini')),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Ketuk tuts di bawah (Mode Getar)', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _notes.length,
                itemBuilder: (context, i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: SizedBox(height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: i % 2 == 0 ? Colors.white : Colors.black87, foregroundColor: i % 2 == 0 ? Colors.black : Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.grey.shade800))),
                        onPressed: () => _playSound(_notes[i]), child: Text(_labels[i], style: const TextStyle(fontSize: 20)),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RpsScreen extends StatefulWidget {
  const RpsScreen({super.key});
  @override
  State<RpsScreen> createState() => _RpsScreenState();
}

class _RpsScreenState extends State<RpsScreen> {
  final List<String> _choices = ['✊', '✌️', '✋']; String _userChoice = '❓'; String _compChoice = '❓'; String _result = 'Pilih senjatamu!'; int _userScore = 0; int _compScore = 0; bool _isAnimating = false; Color _resultColor = Colors.white;

  void _play(int userIndex) async {
    if (_isAnimating) return; setState(() { _isAnimating = true; _userChoice = _choices[userIndex]; _result = 'Goyang...'; _resultColor = Colors.grey; });
    for (int i = 0; i < 10; i++) { await Future.delayed(const Duration(milliseconds: 100)); if (mounted) { setState(() { _compChoice = _choices[Random().nextInt(3)]; }); } }
    final compIndex = Random().nextInt(3); final comp = _choices[compIndex];
    setState(() {
      _compChoice = comp; _isAnimating = false;
      if (userIndex == compIndex) { _result = 'SERI!'; _resultColor = Colors.orange; }
      else if ((userIndex == 0 && compIndex == 1) || (userIndex == 1 && compIndex == 2) || (userIndex == 2 && compIndex == 0)) { _result = 'KAMU MENANG! 🎉'; _resultColor = Colors.green; _userScore++; }
      else { _result = 'KAMU KALAH 😢'; _resultColor = Colors.red; _compScore++; }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Batu Gunting Kertas')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [Column(children: [const Text('KAMU', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)), Text('$_userScore', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.blue))]), const Text('VS', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.grey)), Column(children: [const Text('KOMPUTER', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)), Text('$_compScore', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.red))])]),
            const SizedBox(height: 50),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [Text(_userChoice, style: const TextStyle(fontSize: 80)), const Text('VS', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.grey)), Text(_compChoice, style: const TextStyle(fontSize: 80))]),
            const SizedBox(height: 30),
            Text(_result, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _resultColor)),
            const SizedBox(height: 50),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [_buildChoiceButton(0, '✊', Colors.grey), _buildChoiceButton(1, '✌️', Colors.grey), _buildChoiceButton(2, '✋', Colors.grey)]),
          ],
        ),
      ),
    );
  }

  Widget _buildChoiceButton(int index, String emoji, Color color) {
    return GestureDetector(onTap: () => _play(index), child: Container(width: 80, height: 80, decoration: BoxDecoration(color: const Color(0xFF1E1E1E), shape: BoxShape.circle, border: Border.all(color: Colors.grey, width: 3)), child: Center(child: Text(emoji, style: const TextStyle(fontSize: 40)))));
  }
}

class MathQuizScreen extends StatefulWidget {
  const MathQuizScreen({super.key});
  @override
  State<MathQuizScreen> createState() => _MathQuizScreenState();
}

class _MathQuizScreenState extends State<MathQuizScreen> {
  int _num1 = 0; int _num2 = 0; String _operator = '+'; int _correctAnswer = 0; List<int> _options = []; int _score = 0; int _timeLeft = 10; Timer? _timer; bool _isGameOver = false;

  @override
  void initState() { super.initState(); _generateQuestion(); _startTimer(); }

  void _startTimer() {
    _timer?.cancel(); _timeLeft = 10;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) { if (mounted) { setState(() { if (_timeLeft > 0) { _timeLeft--; } else { _gameOver(); } }); } });
  }

  void _generateQuestion() {
    final rand = Random(); _num1 = rand.nextInt(20) + 1; _num2 = rand.nextInt(20) + 1; final ops = ['+', '-', '×']; _operator = ops[rand.nextInt(ops.length)];
    if (_operator == '+') _correctAnswer = _num1 + _num2;
    else if (_operator == '-') { if (_num1 < _num2) { final temp = _num1; _num1 = _num2; _num2 = temp; } _correctAnswer = _num1 - _num2; }
    else { _correctAnswer = _num1 * _num2; }
    _options = [_correctAnswer];
    while (_options.length < 4) { final wrong = _correctAnswer + rand.nextInt(10) - 5; if (wrong != _correctAnswer && !_options.contains(wrong) && wrong > 0) { _options.add(wrong); } }
    _options.shuffle(); setState(() { _timeLeft = 10; });
  }

  void _checkAnswer(int answer) {
    if (_isGameOver) return;
    if (answer == _correctAnswer) { setState(() { _score += 10; _generateQuestion(); _startTimer(); }); } else { _gameOver(); }
  }

  void _gameOver() { _timer?.cancel(); setState(() { _isGameOver = true; }); }
  void _restart() { setState(() { _score = 0; _isGameOver = false; _generateQuestion(); _startTimer(); }); }

  @override
  void dispose() { _timer?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kuis Matematika')),
      body: _isGameOver
        ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.emoji_events, size: 100, color: Colors.amber), const SizedBox(height: 20), const Text('WAKTU HABIS!', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.red)), const SizedBox(height: 10), Text('Skor Akhir: $_score', style: const TextStyle(fontSize: 24, color: Colors.white)), const SizedBox(height: 30), ElevatedButton(style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15), backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _restart, child: const Text('MAIN LAGI', style: TextStyle(fontSize: 18)))]))
        : Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Skor: $_score', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)), Text('Waktu: $_timeLeft s', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _timeLeft <= 3 ? Colors.red : Colors.blue))]),
                const SizedBox(height: 10),
                LinearProgressIndicator(value: _timeLeft / 10, backgroundColor: Colors.grey.shade800, color: _timeLeft <= 3 ? Colors.red : Colors.blue, minHeight: 10),
                const SizedBox(height: 50),
                Container(padding: const EdgeInsets.all(30), decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade800), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 5))]), child: Text('$_num1 $_operator $_num2 = ?', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white))),
                const SizedBox(height: 50),
                Expanded(child: GridView.builder(gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15), itemCount: 4, itemBuilder: (context, i) { return ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E1E1E), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: BorderSide(color: Colors.grey.shade800)), elevation: 0), onPressed: () => _checkAnswer(_options[i]), child: Text('${_options[i]}', style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold))); })),
              ],
            ),
          ),
    );
  }
}

// ==================== TOOLS BARU ====================

class IdealWeightScreen extends StatefulWidget {
  const IdealWeightScreen({super.key});
  @override
  State<IdealWeightScreen> createState() => _IdealWeightScreenState();
}

class _IdealWeightScreenState extends State<IdealWeightScreen> {
  final _h = TextEditingController(); String _r = '';
  void _hitung() { final h = double.tryParse(_h.text); if (h == null || h <= 0) { setState(() => _r = 'Input tidak valid'); return; } final ideal = (h - 100) - ((h - 100) * 0.1); setState(() => _r = 'Berat ideal: ${ideal.toStringAsFixed(1)} kg'); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Berat Badan Ideal')), body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [TextField(controller: _h, keyboardType: TextInputType.number, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Tinggi (cm)', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)))), const SizedBox(height: 24), SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _hitung, child: const Text('Hitung'))), const SizedBox(height: 30), Text(_r, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white))])));
  }
}

class DiscountScreen extends StatefulWidget {
  const DiscountScreen({super.key});
  @override
  State<DiscountScreen> createState() => _DiscountScreenState();
}

class _DiscountScreenState extends State<DiscountScreen> {
  final _harga = TextEditingController(); final _diskon = TextEditingController(); String _r = '';
  void _hitung() { final h = double.tryParse(_harga.text); final d = double.tryParse(_diskon.text); if (h == null || d == null || h <= 0 || d <= 0) { setState(() => _r = 'Input tidak valid'); return; } final potongan = h * (d / 100); final bayar = h - potongan; setState(() => _r = 'Harga Akhir: Rp ${bayar.toStringAsFixed(0)}\n(Potongan: Rp ${potongan.toStringAsFixed(0)})'); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Penghitung Diskon')), body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [TextField(controller: _harga, keyboardType: TextInputType.number, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Harga Awal (Rp)', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)))), const SizedBox(height: 16), TextField(controller: _diskon, keyboardType: TextInputType.number, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Diskon (%)', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)))), const SizedBox(height: 24), SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _hitung, child: const Text('Hitung'))), const SizedBox(height: 30), Text(_r, textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green))])));
  }
}

class SplitBillScreen extends StatefulWidget {
  const SplitBillScreen({super.key});
  @override
  State<SplitBillScreen> createState() => _SplitBillScreenState();
}

class _SplitBillScreenState extends State<SplitBillScreen> {
  final _total = TextEditingController(); final _orang = TextEditingController(); String _r = '';
  void _hitung() { final t = double.tryParse(_total.text); final o = int.tryParse(_orang.text); if (t == null || o == null || t <= 0 || o <= 0) { setState(() => _r = 'Input tidak valid'); return; } final perOrang = t / o; setState(() => _r = 'Rp ${perOrang.toStringAsFixed(0)} / orang'); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Bagi Tagihan')), body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [TextField(controller: _total, keyboardType: TextInputType.number, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Total Tagihan (Rp)', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)))), const SizedBox(height: 16), TextField(controller: _orang, keyboardType: TextInputType.number, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Jumlah Orang', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)))), const SizedBox(height: 24), SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _hitung, child: const Text('Hitung'))), const SizedBox(height: 30), Text(_r, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orange))])));
  }
}

class RandomNameScreen extends StatefulWidget {
  const RandomNameScreen({super.key});
  @override
  State<RandomNameScreen> createState() => _RandomNameScreenState();
}

class _RandomNameScreenState extends State<RandomNameScreen> {
  final _ctrl = TextEditingController(); String _result = ''; List<String> _names = [];
  void _addName() { if (_ctrl.text.isNotEmpty) { setState(() { _names.add(_ctrl.text); _ctrl.clear(); }); } }
  void _pickRandom() { if (_names.isEmpty) { setState(() => _result = 'Belum ada nama'); return; } final rand = Random(); setState(() => _result = _names[rand.nextInt(_names.length)]); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Nama Acak')), body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [Row(children: [Expanded(child: TextField(controller: _ctrl, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Masukkan Nama', labelStyle: TextStyle(color: Colors.grey), border: OutlineInputBorder(), enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey))))), const SizedBox(width: 10), IconButton(icon: const Icon(Icons.add_circle, color: Colors.white, size: 40), onPressed: _addName)]), const SizedBox(height: 20), SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _pickRandom, child: const Text('PILIH ACAK'))), const SizedBox(height: 20), Text(_result, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white)), const SizedBox(height: 20), Expanded(child: ListView.builder(itemCount: _names.length, itemBuilder: (context, i) => ListTile(title: Text(_names[i], style: const TextStyle(color: Colors.white)), trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setState(() => _names.removeAt(i))))))])));
  }
}

// ==================== GAMES BARU ====================

class TicTacToeScreen extends StatefulWidget {
  const TicTacToeScreen({super.key});
  @override
  State<TicTacToeScreen> createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  List<String> _board = List.filled(9, ''); String _currentPlayer = 'X'; String _winner = '';
  void _handleTap(int index) { if (_board[index] != '' || _winner != '') return; setState(() { _board[index] = _currentPlayer; _checkWinner(); if (_winner == '') _currentPlayer = _currentPlayer == 'X' ? 'O' : 'X'; }); }
  void _checkWinner() { const lines = [[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]]; for (var line in lines) { if (_board[line[0]] != '' && _board[line[0]] == _board[line[1]] && _board[line[1]] == _board[line[2]]) { setState(() => _winner = _board[line[0]]); return; } } if (!_board.contains('')) setState(() => _winner = 'Seri'); }
  void _reset() { setState(() { _board = List.filled(9, ''); _currentPlayer = 'X'; _winner = ''; }); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Tic Tac Toe')), body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(_winner == '' ? 'Giliran: $_currentPlayer' : (_winner == 'Seri' ? 'SERI!' : 'Pemenang: $_winner'), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)), const SizedBox(height: 30), SizedBox(width: 300, height: 300, child: GridView.builder(physics: const NeverScrollableScrollPhysics(), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10), itemCount: 9, itemBuilder: (context, i) { return GestureDetector(onTap: () => _handleTap(i), child: Container(decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade800)), child: Center(child: Text(_board[i], style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: _board[i] == 'X' ? Colors.white : Colors.grey))))); })), const SizedBox(height: 30), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _reset, child: const Text('Main Lagi'))]));
  }
}

class ColorGameScreen extends StatefulWidget {
  const ColorGameScreen({super.key});
  @override
  State<ColorGameScreen> createState() => _ColorGameScreenState();
}

class _ColorGameScreenState extends State<ColorGameScreen> {
  final List<Color> _colors = [Colors.red.shade900, Colors.green.shade900, Colors.blue.shade900, Colors.yellow.shade900, Colors.purple.shade900, Colors.orange.shade900]; final List<String> _names = ['MERAH', 'HIJAU', 'BIRU', 'KUNING', 'UNGU', 'JINGGA']; int _targetIndex = 0; int _score = 0; bool _isGameOver = false;
  @override void initState() { super.initState(); _newRound(); }
  void _newRound() { setState(() { _targetIndex = Random().nextInt(_colors.length); }); }
  void _check(int index) { if (_isGameOver) return; if (index == _targetIndex) { setState(() { _score++; _newRound(); }); } else { setState(() => _isGameOver = true); } }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Tebak Warna')), body: _isGameOver ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('GAME OVER', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.red)), Text('Skor: $_score', style: const TextStyle(fontSize: 24, color: Colors.white)), const SizedBox(height: 20), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: () => setState(() { _score = 0; _isGameOver = false; _newRound(); }), child: const Text('Main Lagi'))])) : Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Skor: $_score', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)), const SizedBox(height: 20), Container(width: 150, height: 150, decoration: BoxDecoration(color: _colors[_targetIndex], shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2), boxShadow: [BoxShadow(color: _colors[_targetIndex].withOpacity(0.5), blurRadius: 20)])), const SizedBox(height: 40), Wrap(spacing: 10, runSpacing: 10, children: List.generate(_names.length, (i) { return ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: _colors[i], foregroundColor: Colors.white), onPressed: () => _check(i), child: Text(_names[i])); }))]));
  }
}

class TapGameScreen extends StatefulWidget {
  const TapGameScreen({super.key});
  @override
  State<TapGameScreen> createState() => _TapGameScreenState();
}

class _TapGameScreenState extends State<TapGameScreen> {
  int _taps = 0; int _timeLeft = 5; Timer? _timer; bool _isPlaying = false; bool _isDone = false;
  void _start() { setState(() { _taps = 0; _timeLeft = 5; _isPlaying = true; _isDone = false; }); _timer = Timer.periodic(const Duration(seconds: 1), (t) { if (mounted) { setState(() { _timeLeft--; if (_timeLeft <= 0) { _isPlaying = false; _isDone = true; t.cancel(); } }); } }); }
  void _tap() { if (!_isPlaying) return; setState(() => _taps++); }
  @override void dispose() { _timer?.cancel(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Tap Cepat')), body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(_isDone ? 'SELESAI!' : 'Waktu: $_timeLeft s', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)), const SizedBox(height: 20), Text('Taps: $_taps', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white)), const SizedBox(height: 40), if (!_isPlaying && !_isDone) ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _start, child: const Text('MULAI')) else if (_isPlaying) GestureDetector(onTap: _tap, child: Container(width: 200, height: 200, decoration: BoxDecoration(color: const Color(0xFF1E1E1E), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)), child: const Center(child: Text('TAP!', style: TextStyle(fontSize: 40, color: Colors.white, fontWeight: FontWeight.bold))))) else ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _start, child: const Text('MAIN LAGI'))])));
  }
}

class SuwitJawaScreen extends StatefulWidget {
  const SuwitJawaScreen({super.key});
  @override
  State<SuwitJawaScreen> createState() => _SuwitJawaScreenState();
}

class _SuwitJawaScreenState extends State<SuwitJawaScreen> {
  final List<String> _choices = ['🐘', '👤', '🐜']; String _userChoice = '❓'; String _compChoice = '❓'; String _result = 'Pilih!'; int _userScore = 0; int _compScore = 0; Color _resultColor = Colors.white;
  void _play(int userIndex) {
    final compIndex = Random().nextInt(3);
    setState(() {
      _userChoice = _choices[userIndex]; _compChoice = _choices[compIndex];
      if (userIndex == compIndex) { _result = 'SERI!'; _resultColor = Colors.orange; }
      else if ((userIndex == 0 && compIndex == 1) || (userIndex == 1 && compIndex == 2) || (userIndex == 2 && compIndex == 0)) { _result = 'KAMU MENANG! 🎉'; _resultColor = Colors.green; _userScore++; }
      else { _result = 'KAMU KALAH 😢'; _resultColor = Colors.red; _compScore++; }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Suwit Jawa')), body: Padding(padding: const EdgeInsets.all(20), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [Column(children: [const Text('KAMU', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)), Text('$_userScore', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white))]), const Text('VS', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.grey)), Column(children: [const Text('KOMPUTER', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)), Text('$_compScore', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.grey))])]), const SizedBox(height: 50), Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [Text(_userChoice, style: const TextStyle(fontSize: 80)), const Text('VS', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.grey)), Text(_compChoice, style: const TextStyle(fontSize: 80))]), const SizedBox(height: 30), Text(_result, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _resultColor)), const SizedBox(height: 50), Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [_buildChoiceButton(0, '🐘'), _buildChoiceButton(1, '👤'), _buildChoiceButton(2, '🐜')])])));
  }
  Widget _buildChoiceButton(int index, String emoji) {
    return GestureDetector(onTap: () => _play(index), child: Container(width: 80, height: 80, decoration: BoxDecoration(color: const Color(0xFF1E1E1E), shape: BoxShape.circle, border: Border.all(color: Colors.grey, width: 3)), child: Center(child: Text(emoji, style: const TextStyle(fontSize: 40)))));
  }
}

// ==================== GAME BARU: ULAR TANGGA ====================
class SnakeLadderScreen extends StatefulWidget {
  const SnakeLadderScreen({super.key});
  @override
  State<SnakeLadderScreen> createState() => _SnakeLadderScreenState();
}

class _SnakeLadderScreenState extends State<SnakeLadderScreen> {
  int _player1Pos = 0;
  int _player2Pos = 0;
  int _currentPlayer = 1;
  int _dice = 0;
  String _msg = 'Lempar dadu untuk mulai!';
  bool _isRolling = false;

  final Map<int, int> _ladders = {2: 23, 8: 34, 20: 77, 32: 68, 41: 79, 74: 88, 82: 100};
  final Map<int, int> _snakes = {29: 9, 38: 15, 47: 5, 53: 33, 62: 37, 86: 54, 92: 70, 97: 25};

  void _rollDice() async {
    if (_isRolling) return;
    setState(() { _isRolling = true; _msg = 'Mengocok dadu...'; });
    
    for (int i = 0; i < 10; i++) {
      await Future.delayed(const Duration(milliseconds: 100));
      if (mounted) setState(() => _dice = Random().nextInt(6) + 1);
    }

    final roll = _dice;
    int newPos = _currentPlayer == 1 ? _player1Pos + roll : _player2Pos + roll;
    
    String info = 'Pemain $_currentPlayer dapat $roll. ';

    if (newPos > 100) {
      info += 'Terlalu jauh!';
    } else {
      if (_ladders.containsKey(newPos)) {
        info += 'Naik tangga ke ${_ladders[newPos]}! ';
        newPos = _ladders[newPos]!;
      } else if (_snakes.containsKey(newPos)) {
        info += 'Digigit ular turun ke ${_snakes[newPos]}! ';
        newPos = _snakes[newPos]!;
      }

      if (_currentPlayer == 1) { _player1Pos = newPos; } else { _player2Pos = newPos; }
      info += 'Posisi: $newPos.';
    }

    setState(() {
      _isRolling = false;
      _msg = info;
      if (newPos == 100) {
        _msg = 'PEMAIN $_currentPlayer MENANG! 🎉';
      } else {
        _currentPlayer = _currentPlayer == 1 ? 2 : 1;
      }
    });
  }

  void _reset() {
    setState(() { _player1Pos = 0; _player2Pos = 0; _currentPlayer = 1; _dice = 0; _msg = 'Lempar dadu untuk mulai!'; });
  }

  @override
  Widget build(BuildContext context) {
    bool isWin = _player1Pos == 100 || _player2Pos == 100;

    return Scaffold(
      appBar: AppBar(title: const Text('Ular Tangga')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildPlayerInfo('Pemain 1', _player1Pos, Colors.white, _currentPlayer == 1),
                _buildPlayerInfo('Pemain 2', _player2Pos, Colors.grey, _currentPlayer == 2),
              ],
            ),
            const SizedBox(height: 10),
            Text(_msg, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 10),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final cellSize = constraints.maxWidth / 10;
                  return Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade800), color: const Color(0xFF1E1E1E)),
                        child: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 10),
                          itemCount: 100,
                          itemBuilder: (context, i) {
                            int num = 100 - i;
                            return Container(
                              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade800), color: i % 2 == 0 ? Colors.grey.shade900 : const Color(0xFF1E1E1E)),
                              child: Center(child: Text('$num', style: const TextStyle(fontSize: 10, color: Colors.white))),
                            );
                          },
                        ),
                      ),
                      if (_player1Pos > 0) _buildPlayerMarker(_player1Pos, Colors.white, -5, cellSize),
                      if (_player2Pos > 0) _buildPlayerMarker(_player2Pos, Colors.grey, 5, cellSize),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            if (isWin)
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _reset, child: const Text('Main Lagi'))
            else
              ElevatedButton(
                onPressed: _isRolling ? null : _rollDice,
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15), backgroundColor: Colors.white, foregroundColor: Colors.black),
                child: _isRolling ? const CircularProgressIndicator(color: Colors.black) : const Text('LEMPAR DADU 🎲'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayerInfo(String name, int pos, Color color, bool isActive) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: isActive ? color.withOpacity(0.2) : Colors.transparent, borderRadius: BorderRadius.circular(10), border: Border.all(color: isActive ? color : Colors.transparent, width: 2)),
      child: Column(children: [Text(name, style: TextStyle(fontWeight: FontWeight.bold, color: color)), Text('Kotak: $pos', style: const TextStyle(fontSize: 18, color: Colors.white))]),
    );
  }

  Widget _buildPlayerMarker(int pos, Color color, double offset, double cellSize) {
    int row = (100 - pos) ~/ 10;
    int col = (100 - pos) % 10;
    if (row % 2 != 0) col = 9 - col;
    return Positioned(
      top: row * cellSize + offset,
      left: col * cellSize + offset,
      child: Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle, border: Border.all(color: Colors.black))),
    );
  }
}

// ==================== GAME BARU: KARTU REMI ====================
class CardGameScreen extends StatefulWidget {
  const CardGameScreen({super.key});
  @override
  State<CardGameScreen> createState() => _CardGameScreenState();
}

class _CardGameScreenState extends State<CardGameScreen> {
  int _currentCard = 0;
  int _nextCard = 0;
  int _score = 0;
  bool _isGameOver = false;
  String _msg = 'Tebak: Lebih Tinggi atau Rendah?';

  @override
  void initState() { super.initState(); _currentCard = Random().nextInt(13) + 1; }

  void _guess(bool isHigher) {
    if (_isGameOver) return;
    setState(() {
      _nextCard = Random().nextInt(13) + 1;
      if (_nextCard == _currentCard) {
        _msg = 'SERI! Kartu sama.';
      } else if ((isHigher && _nextCard > _currentCard) || (!isHigher && _nextCard < _currentCard)) {
        _score++;
        _msg = 'BENAR! Skor +1';
        _currentCard = _nextCard;
      } else {
        _isGameOver = true;
        _msg = 'SALAH! Game Over.';
      }
    });
  }

  String _cardName(int val) {
    if (val == 1) return 'A';
    if (val == 11) return 'J';
    if (val == 12) return 'Q';
    if (val == 13) return 'K';
    return '$val';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kartu Remi')),
      body: _isGameOver
        ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('GAME OVER', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.red)),
            Text('Skor Akhir: $_score', style: const TextStyle(fontSize: 24, color: Colors.white)),
            const SizedBox(height: 20),
            ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: () => setState(() { _score = 0; _isGameOver = false; _currentCard = Random().nextInt(13) + 1; _msg = 'Tebak: Lebih Tinggi atau Rendah?'; }), child: const Text('Main Lagi')),
          ]))
        : Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Skor: $_score', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 20),
                Text(_msg, style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic, color: Colors.grey)),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildCard(_cardName(_currentCard)),
                    const SizedBox(width: 20),
                    const Icon(Icons.arrow_forward, size: 40, color: Colors.grey),
                    const SizedBox(width: 20),
                    _buildCard('?'),
                  ],
                ),
                const SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                      onPressed: () => _guess(true),
                      child: const Text('LEBIH TINGGI ⬆️'),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.shade800, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                      onPressed: () => _guess(false),
                      child: const Text('LEBIH RENDAH ⬇️'),
                    ),
                  ],
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildCard(String text) {
    return Container(
      width: 100, height: 140,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 5))]),
      child: Center(child: Text(text, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.black))),
    );
  }
}

// ==================== GAME BARU: WHACK-A-MOLE ====================
class WhackAMoleScreen extends StatefulWidget {
  const WhackAMoleScreen({super.key});
  @override
  State<WhackAMoleScreen> createState() => _WhackAMoleScreenState();
}

class _WhackAMoleScreenState extends State<WhackAMoleScreen> {
  List<bool> _moles = List.filled(9, false);
  int _score = 0;
  int _timeLeft = 30;
  Timer? _gameTimer;
  Timer? _moleTimer;
  bool _isPlaying = false;
  bool _isGameOver = false;

  void _startGame() {
    setState(() {
      _score = 0;
      _timeLeft = 30;
      _isPlaying = true;
      _isGameOver = false;
      _moles = List.filled(9, false);
    });

    _gameTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (mounted) {
        setState(() {
          _timeLeft--;
          if (_timeLeft <= 0) { _isPlaying = false; _isGameOver = true; t.cancel(); _moleTimer?.cancel(); }
        });
      }
    });

    _moleTimer = Timer.periodic(const Duration(milliseconds: 800), (t) {
      if (mounted && _isPlaying) {
        setState(() {
          _moles = List.filled(9, false);
          int randomIndex = Random().nextInt(9);
          _moles[randomIndex] = true;
        });
      }
    });
  }

  void _whack(int index) {
    if (!_isPlaying || !_moles[index]) return;
    setState(() { _score += 10; _moles[index] = false; });
  }

  @override
  void dispose() { _gameTimer?.cancel(); _moleTimer?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pukul Tikus')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Skor: $_score', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
              Text('Waktu: $_timeLeft s', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _timeLeft <= 5 ? Colors.red : Colors.grey)),
            ]),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10),
                itemCount: 9,
                itemBuilder: (context, i) {
                  return GestureDetector(
                    onTap: () => _whack(i),
                    child: Container(
                      decoration: BoxDecoration(color: const Color(0xFF2C2C2C), borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade800, width: 3)),
                      child: Center(
                        child: _moles[i] ? const Text('🐭', style: TextStyle(fontSize: 50)) : const SizedBox(),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            if (!_isPlaying && !_isGameOver) ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _startGame, child: const Text('MULAI')),
            if (_isGameOver) Column(children: [
              Text('SKOR AKHIR: $_score', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 10),
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black), onPressed: _startGame, child: const Text('MAIN LAGI')),
            ]),
          ],
        ),
      ),
    );
  }
}
