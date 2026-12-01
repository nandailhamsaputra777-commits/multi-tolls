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
        colorSchemeSeed: const Color(0xFF6C63FF),
        scaffoldBackgroundColor: const Color(0xFFF5F6FA), // Background abu-abu terang
      ),
      home: const MainNavigation(),
    );
  }
}

// ==================== NAVIGASI UTAMA (BOTTOM NAV) ====================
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
              const Text(
                'Halo, Selamat Datang! 👋',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Text(
                'Selamat datang di aplikasi Multi Tools.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 30),

              // Kartu Developer
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C63FF).withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.code, color: Colors.white, size: 30),
                        SizedBox(width: 10),
                        Text(
                          'Powered by',
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'NANDA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Flutter Developer',
                      style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Shortcut Cepat
              const Text(
                'Akses Cepat',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: _buildQuickAccess(
                      context,
                      'Kalkulator',
                      Icons.calculate,
                      Colors.blue,
                      const CalcScreen(),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _buildQuickAccess(
                      context,
                      'Tebak Angka',
                      Icons.videogame_asset,
                      Colors.pink,
                      const GuessGameScreen(),
                    ),
                  ),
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
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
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
      _Tool('Kalkulator', Icons.calculate, const Color(0xFF6C63FF), const CalcScreen()),
      _Tool('BMI', Icons.monitor_weight, const Color(0xFFFF6584), const BmiScreen()),
      _Tool('Konversi Unit', Icons.swap_horiz, const Color(0xFF4CAF50), const UnitScreen()),
      _Tool('Stopwatch', Icons.timer, const Color(0xFFFF9800), const StopwatchScreen()),
      _Tool('QR Generator', Icons.qr_code, const Color(0xFF2196F3), const QrScreen()),
      _Tool('Password', Icons.lock, const Color(0xFF9C27B0), const PasswordScreen()),
      _Tool('Catatan', Icons.note, const Color(0xFF009688), const NotesScreen()),
      _Tool('Piano Mini', Icons.piano, const Color(0xFF795548), const PianoScreen()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Tools'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 1.05,
        ),
        itemCount: tools.length,
        itemBuilder: (context, i) {
          final t = tools[i];
          return InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => t.screen)),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: t.color.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: t.color.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(t.icon, size: 30, color: t.color),
                  ),
                  const SizedBox(height: 12),
                  Text(t.title, style: const TextStyle(fontWeight: FontWeight.w600)),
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
      _Tool('Tebak Angka', Icons.videogame_asset, const Color(0xFFE91E63), const GuessGameScreen()),
      _Tool('Simon Says', Icons.color_lens, const Color(0xFFFFC107), const SimonSaysScreen()),
      _Tool('Tebak Bom', Icons.dangerous, const Color(0xFF607D8B), const TebakBomScreen()),
      _Tool('Memory', Icons.extension, const Color(0xFF00BCD4), const MemoryGameScreen()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Games'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 1.05,
        ),
        itemCount: games.length,
        itemBuilder: (context, i) {
          final g = games[i];
          return InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => g.screen)),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: g.color.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: g.color.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(g.icon, size: 30, color: g.color),
                  ),
                  const SizedBox(height: 12),
                  Text(g.title, style: const TextStyle(fontWeight: FontWeight.w600)),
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
  final Color color;
  final Widget screen;
  _Tool(this.title, this.icon, this.color, this.screen);
}

// ==================== SEMUA FITUR ====================

class CalcScreen extends StatefulWidget {
  const CalcScreen({super.key});
  @override
  State<CalcScreen> createState() => _CalcScreenState();
}

class _CalcScreenState extends State<CalcScreen> {
  String _display = '0';
  double _num1 = 0;
  String _op = '';
  bool _newNum = true;

  void _tap(String v) {
    setState(() {
      if (v == 'C') {
        _display = '0'; _num1 = 0; _op = ''; _newNum = true;
      } else if (v == '⌫') {
        _display = _display.length > 1 ? _display.substring(0, _display.length - 1) : '0';
      } else if (v == '=') {
        _calc();
      } else if (['+', '-', '×', '÷'].contains(v)) {
        _num1 = double.tryParse(_display) ?? 0;
        _op = v; _newNum = true;
      } else {
        if (_newNum) { _display = v == '.' ? '0.' : v; _newNum = false; }
        else { if (v == '.' && _display.contains('.')) return; _display += v; }
      }
    });
  }

  void _calc() {
    final n2 = double.tryParse(_display) ?? 0;
    double r;
    switch (_op) {
      case '+': r = _num1 + n2; break;
      case '-': r = _num1 - n2; break;
      case '×': r = _num1 * n2; break;
      case '÷':
        if (n2 == 0) { _display = 'Error'; _newNum = true; return; }
        r = _num1 / n2; break;
      default: return;
    }
    _display = r.toString().replaceAll(RegExp(r'\.0$'), '');
    _op = ''; _newNum = true;
  }

  Widget _btn(String l, {Color? c, Color? tc}) => Expanded(
    child: Padding(
      padding: const EdgeInsets.all(4),
      child: SizedBox(
        height: 68,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: c ?? Theme.of(context).cardColor,
            foregroundColor: tc,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          onPressed: () => _tap(l),
          child: Text(l, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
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
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: FittedBox(child: Text(_display, style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold))),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: [
              Row(children: [
                _btn('C', c: Colors.red.shade100, tc: Colors.red),
                _btn('⌫'),
                _btn('%', c: Colors.blue.shade100, tc: Colors.blue),
                _btn('÷', c: Colors.blue.shade100, tc: Colors.blue),
              ]),
              Row(children: [
                _btn('7'), _btn('8'), _btn('9'),
                _btn('×', c: Colors.blue.shade100, tc: Colors.blue),
              ]),
              Row(children: [
                _btn('4'), _btn('5'), _btn('6'),
                _btn('-', c: Colors.blue.shade100, tc: Colors.blue),
              ]),
              Row(children: [
                _btn('1'), _btn('2'), _btn('3'),
                _btn('+', c: Colors.blue.shade100, tc: Colors.blue),
              ]),
              Row(children: [
                _btn('0'), _btn('.'),
                _btn('=', c: Colors.blue, tc: Colors.white),
              ]),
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
  final _h = TextEditingController();
  final _w = TextEditingController();
  String _r = '';
  Color _c = Colors.grey;

  void _hitung() {
    final h = double.tryParse(_h.text);
    final w = double.tryParse(_w.text);
    if (h == null || w == null || h <= 0 || w <= 0) {
      setState(() { _r = 'Input tidak valid'; _c = Colors.red; });
      return;
    }
    final b = w / ((h / 100) * (h / 100));
    String cat; Color c;
    if (b < 18.5) { cat = 'Kurus'; c = Colors.blue; }
    else if (b < 25) { cat = 'Normal'; c = Colors.green; }
    else if (b < 30) { cat = 'Gemuk'; c = Colors.orange; }
    else { cat = 'Obesitas'; c = Colors.red; }
    setState(() { _r = '${b.toStringAsFixed(1)} - $cat'; _c = c; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          TextField(controller: _h, keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Tinggi (cm)', border: OutlineInputBorder())),
          const SizedBox(height: 16),
          TextField(controller: _w, keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Berat (kg)', border: OutlineInputBorder())),
          const SizedBox(height: 24),
          SizedBox(width: double.infinity, height: 50,
            child: ElevatedButton(onPressed: _hitung, child: const Text('Hitung'))),
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: _c.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _c, width: 2),
            ),
            child: Text(_r.isEmpty ? '-' : _r,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: _c)),
          ),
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
  final _ctrl = TextEditingController();
  String _cat = 'Panjang';
  String _from = 'Meter';
  String _to = 'Kilometer';
  String _r = '';

  final Map<String, Map<String, double>> _u = {
    'Panjang': {'Meter': 1, 'Kilometer': 1000, 'Centimeter': 0.01, 'Milimeter': 0.001},
    'Berat': {'Kilogram': 1, 'Gram': 0.001, 'Ton': 1000, 'Pon': 0.453592},
    'Suhu': {'Celsius': 1, 'Fahrenheit': 1, 'Kelvin': 1},
  };

  void _conv() {
    final v = double.tryParse(_ctrl.text);
    if (v == null) { setState(() => _r = '-'); return; }
    double res;
    if (_cat == 'Suhu') {
      if (_from == 'Celsius' && _to == 'Fahrenheit') res = v * 9 / 5 + 32;
      else if (_from == 'Celsius' && _to == 'Kelvin') res = v + 273.15;
      else if (_from == 'Fahrenheit' && _to == 'Celsius') res = (v - 32) * 5 / 9;
      else if (_from == 'Fahrenheit' && _to == 'Kelvin') res = (v - 32) * 5 / 9 + 273.15;
      else if (_from == 'Kelvin' && _to == 'Celsius') res = v - 273.15;
      else if (_from == 'Kelvin' && _to == 'Fahrenheit') res = (v - 273.15) * 9 / 5 + 32;
      else res = v;
    } else {
      res = v * _u[_cat]![_from]! / _u[_cat]![_to]!;
    }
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
            value: _cat,
            decoration: const InputDecoration(labelText: 'Kategori', border: OutlineInputBorder()),
            items: _u.keys.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (v) => setState(() { _cat = v!; _r = ''; }),
          ),
          const SizedBox(height: 16),
          TextField(controller: _ctrl, keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Nilai', border: OutlineInputBorder()),
            onChanged: (_) => _conv()),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: DropdownButtonFormField<String>(
              value: _from,
              decoration: const InputDecoration(labelText: 'Dari', border: OutlineInputBorder()),
              items: units.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() { _from = v!; _conv(); }),
            )),
            const SizedBox(width: 10),
            Expanded(child: DropdownButtonFormField<String>(
              value: _to,
              decoration: const InputDecoration(labelText: 'Ke', border: OutlineInputBorder()),
              items: units.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() { _to = v!; _conv(); }),
            )),
          ]),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: Text(_r.isEmpty ? '-' : _r,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.blue)),
          ),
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
  final Stopwatch _sw = Stopwatch();
  Timer? _t;

  void _toggle() {
    if (_sw.isRunning) { _sw.stop(); _t?.cancel(); }
    else { _sw.start(); _t = Timer.periodic(const Duration(milliseconds: 50), (_) => setState(() {})); }
    setState(() {});
  }

  void _reset() { _sw.reset(); _sw.stop(); _t?.cancel(); setState(() {}); }

  String _fmt(int ms) {
    final m = (ms ~/ 60000).toString().padLeft(2, '0');
    final s = ((ms % 60000) ~/ 1000).toString().padLeft(2, '0');
    final c = ((ms % 1000) ~/ 10).toString().padLeft(2, '0');
    return '$m:$s.$c';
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
            Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orange.withOpacity(0.1),
                border: Border.all(color: Colors.orange, width: 3),
              ),
              child: Text(_fmt(_sw.elapsedMilliseconds),
                style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 40),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                  backgroundColor: _sw.isRunning ? Colors.red : Colors.green,
                  foregroundColor: Colors.white,
                ),
                onPressed: _toggle,
                icon: Icon(_sw.isRunning ? Icons.pause : Icons.play_arrow),
                label: Text(_sw.isRunning ? 'Stop' : 'Mulai'),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16)),
                onPressed: _reset,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
              ),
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
  final _c = TextEditingController();
  String _d = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QR Generator')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          TextField(controller: _c,
            decoration: const InputDecoration(labelText: 'Teks / URL', border: OutlineInputBorder()),
            onChanged: (v) => setState(() => _d = v)),
          const SizedBox(height: 30),
          if (_d.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.white,
              child: QrImageView(data: _d, version: QrVersions.auto, size: 250),
            )
          else
            Container(
              width: 250, height: 250,
              color: Colors.grey.shade200,
              child: const Icon(Icons.qr_code, size: 80, color: Colors.grey),
            ),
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
  String _p = '';
  double _len = 16;
  bool _up = true, _low = true, _num = true, _sym = true;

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
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.purple.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: SelectableText(_p.isEmpty ? 'Klik Generate' : _p,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'monospace'),
              textAlign: TextAlign.center),
          ),
          const SizedBox(height: 20),
          Row(children: [
            Text('Panjang: ${_len.toInt()}'),
            Expanded(child: Slider(value: _len, min: 6, max: 32, divisions: 26, onChanged: (v) => setState(() => _len = v))),
          ]),
          CheckboxListTile(title: const Text('Huruf Besar'), value: _up, onChanged: (v) => setState(() => _up = v!)),
          CheckboxListTile(title: const Text('Huruf Kecil'), value: _low, onChanged: (v) => setState(() => _low = v!)),
          CheckboxListTile(title: const Text('Angka'), value: _num, onChanged: (v) => setState(() => _num = v!)),
          CheckboxListTile(title: const Text('Simbol'), value: _sym, onChanged: (v) => setState(() => _sym = v!)),
          const SizedBox(height: 16),
          SizedBox(width: double.infinity, height: 50,
            child: ElevatedButton(onPressed: _gen, child: const Text('Generate'))),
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
    if (raw != null) {
      final l = jsonDecode(raw) as List;
      setState(() => _notes = l.map((e) => Map<String, String>.from(e)).toList());
    }
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('notes', jsonEncode(_notes));
  }

  void _add() async {
    final tc = TextEditingController();
    final cc = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Catatan Baru'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: tc, decoration: const InputDecoration(labelText: 'Judul')),
          const SizedBox(height: 10),
          TextField(controller: cc, decoration: const InputDecoration(labelText: 'Isi'), maxLines: 3),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Simpan')),
        ],
      ),
    );
    if (ok == true && tc.text.isNotEmpty) {
      setState(() => _notes.add({'title': tc.text, 'content': cc.text}));
      await _save();
    }
  }

  void _del(int i) async { setState(() => _notes.removeAt(i)); await _save(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catatan')),
      body: _notes.isEmpty
          ? const Center(child: Text('Belum ada catatan'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _notes.length,
              itemBuilder: (_, i) => Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(Icons.note, color: Colors.teal),
                  title: Text(_notes[i]['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(_notes[i]['content']!),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _del(i),
                  ),
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton(onPressed: _add, child: const Icon(Icons.add)),
    );
  }
}

class GuessGameScreen extends StatefulWidget {
  const GuessGameScreen({super.key});
  @override
  State<GuessGameScreen> createState() => _GuessGameScreenState();
}

class _GuessGameScreenState extends State<GuessGameScreen> {
  int _target = Random().nextInt(100) + 1;
  final _ctrl = TextEditingController();
  String _msg = 'Tebak angka 1 - 100';
  Color _color = Colors.black;
  int _attempts = 0;
  bool _isWin = false;

  void _check() {
    final guess = int.tryParse(_ctrl.text);
    if (guess == null) return;
    setState(() {
      _attempts++;
      if (guess == _target) {
        _msg = 'BENAR! Angkanya $_target.\nKamu menebak $_attempts kali.';
        _color = Colors.green;
        _isWin = true;
      } else if (guess < _target) {
        _msg = 'Terlalu KECIL! (Tebakan ke-$_attempts)';
        _color = Colors.orange;
      } else {
        _msg = 'Terlalu BESAR! (Tebakan ke-$_attempts)';
        _color = Colors.red;
      }
      _ctrl.clear();
    });
  }

  void _reset() {
    setState(() {
      _target = Random().nextInt(100) + 1;
      _msg = 'Tebak angka 1 - 100';
      _color = Colors.black;
      _attempts = 0;
      _isWin = false;
      _ctrl.clear();
    });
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
            Icon(_isWin ? Icons.emoji_events : Icons.help_outline, 
                 size: 80, color: _isWin ? Colors.amber : Colors.grey),
            const SizedBox(height: 20),
            Text(_msg, textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _color)),
            const SizedBox(height: 30),
            if (!_isWin) ...[
              TextField(
                controller: _ctrl,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  labelText: 'Masukkan angka',
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) => _check(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton(onPressed: _check, child: const Text('TEBAK')),
              ),
            ],
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.refresh),
              label: const Text('Main Lagi'),
            ),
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
  List<int> _sequence = [];
  List<int> _userSequence = [];
  int _activeColor = -1;
  bool _isPlaying = false;
  bool _isGameOver = false;
  int _level = 0;

  final List<Color> _colors = [
    Colors.red, Colors.green, Colors.blue, Colors.yellow
  ];

  void _startGame() {
    setState(() {
      _sequence.clear();
      _userSequence.clear();
      _isGameOver = false;
      _level = 1;
      _isPlaying = true;
    });
    _nextSequence();
  }

  void _nextSequence() {
    _sequence.add(Random().nextInt(4));
    _playSequence();
  }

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
    
    setState(() {
      _activeColor = index;
      _userSequence.add(index);
    });
    
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => _activeColor = -1);
    });

    final currentIndex = _userSequence.length - 1;
    if (_userSequence[currentIndex] != _sequence[currentIndex]) {
      setState(() {
        _isGameOver = true;
        _isPlaying = false;
      });
      return;
    }

    if (_userSequence.length == _sequence.length) {
      setState(() {
        _level++;
        _isPlaying = true;
      });
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) _nextSequence();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simon Says')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(_isGameOver ? 'GAME OVER' : 'Level: $_level', 
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, 
              color: _isGameOver ? Colors.red : Colors.black)),
          const SizedBox(height: 20),
          if (_isGameOver || _level == 0) ...[
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                backgroundColor: Colors.blue, foregroundColor: Colors.white,
              ),
              onPressed: _startGame,
              child: Text(_level == 0 ? 'MULAI' : 'MAIN LAGI', style: const TextStyle(fontSize: 20)),
            ),
          ] else ...[
            Text(_isPlaying ? 'Tunggu...' : 'Giliranmu!', 
              style: const TextStyle(fontSize: 18, color: Colors.grey)),
          ],
          const SizedBox(height: 40),
          SizedBox(
            width: 300, height: 300,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10,
              ),
              itemCount: 4,
              itemBuilder: (context, i) {
                final isActive = _activeColor == i;
                return GestureDetector(
                  onTap: () => _handleTap(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 100),
                    decoration: BoxDecoration(
                      color: isActive ? _colors[i] : _colors[i].withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: isActive ? [
                        BoxShadow(color: _colors[i], blurRadius: 20, spreadRadius: 5)
                      ] : [],
                    ),
                  ),
                );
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
  List<bool> _boxes = [];
  List<bool> _opened = [];
  bool _gameOver = false;
  int _score = 0;

  @override
  void initState() {
    super.initState();
    _initGame();
  }

  void _initGame() {
    _boxes = List.generate(9, (_) => false);
    _opened = List.generate(9, (_) => false);
    
    List<int> indices = List.generate(9, (i) => i)..shuffle();
    _boxes[indices[0]] = true;
    _boxes[indices[1]] = true;
    
    _gameOver = false;
    _score = 0;
  }

  void _tapBox(int i) {
    if (_opened[i] || _gameOver) return;

    setState(() {
      _opened[i] = true;
      if (_boxes[i]) {
        _gameOver = true;
      } else {
        _score += 10;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tebak Bom')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(_gameOver ? 'BOOM! Kamu Kena Bom 💣' : 'Skor: $_score',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, 
                color: _gameOver ? Colors.red : Colors.green)),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10,
                ),
                itemCount: 9,
                itemBuilder: (context, i) {
                  bool isOpened = _opened[i];
                  bool isBomb = _boxes[i];
                  
                  Widget icon = const SizedBox();
                  Color bgColor = Colors.grey.shade300;
                  
                  if (isOpened) {
                    if (isBomb) {
                      icon = const Icon(Icons.dangerous, color: Colors.red, size: 50);
                      bgColor = Colors.red.shade100;
                    } else {
                      icon = const Icon(Icons.diamond, color: Colors.blue, size: 50);
                      bgColor = Colors.blue.shade100;
                    }
                  }
                  
                  return GestureDetector(
                    onTap: () => _tapBox(i),
                    child: Container(
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: Center(child: icon),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            if (_gameOver)
              ElevatedButton(
                onPressed: () => setState(() => _initGame()),
                child: const Text('Main Lagi'),
              ),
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
  final List<IconData> _icons = [
    Icons.pets, Icons.star, Icons.favorite, Icons.sports_esports, Icons.icecream, Icons.music_note
  ];
  
  late List<IconData> _cards;
  late List<bool> _revealed;
  int _firstCard = -1;
  int _secondCard = -1;
  int _matched = 0;
  int _moves = 0;
  bool _isChecking = false;

  @override
  void initState() {
    super.initState();
    _initGame();
  }

  void _initGame() {
    _cards = [..._icons, ..._icons]..shuffle();
    _revealed = List.generate(12, (_) => false);
    _firstCard = -1;
    _secondCard = -1;
    _matched = 0;
    _moves = 0;
    _isChecking = false;
  }

  void _handleTap(int i) {
    if (_revealed[i] || _isChecking) return;

    setState(() {
      _revealed[i] = true;
      if (_firstCard == -1) {
        _firstCard = i;
      } else {
        _secondCard = i;
        _moves++;
        _checkMatch();
      }
    });
  }

  void _checkMatch() {
    if (_cards[_firstCard] == _cards[_secondCard]) {
      setState(() {
        _matched++;
        _firstCard = -1;
        _secondCard = -1;
      });
    } else {
      _isChecking = true;
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) {
          setState(() {
            _revealed[_firstCard] = false;
            _revealed[_secondCard] = false;
            _firstCard = -1;
            _secondCard = -1;
            _isChecking = false;
          });
        }
      });
    }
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Gerakan: $_moves', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                if (isWin) 
                  const Text('MENANG! 🎉', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10,
                ),
                itemCount: 12,
                itemBuilder: (context, i) {
                  return GestureDetector(
                    onTap: () => _handleTap(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      decoration: BoxDecoration(
                        color: _revealed[i] ? Colors.white : const Color(0xFF6C63FF),
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 5, offset: const Offset(0, 3),
                          )
                        ],
                      ),
                      child: Center(
                        child: _revealed[i] 
                          ? Icon(_cards[i], size: 40, color: const Color(0xFF6C63FF))
                          : const Icon(Icons.question_mark, color: Colors.white, size: 40),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (isWin)
              ElevatedButton(
                onPressed: _initGame,
                child: const Text('Main Lagi'),
              ),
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
  final List<int> _notes = [261, 293, 329, 349, 392, 440, 493, 523];
  final List<String> _labels = ['Do', 'Re', 'Mi', 'Fa', 'Sol', 'La', 'Si', 'Do'];

  void _playSound(int frequency) async {
    HapticFeedback.mediumImpact();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Piano Mini')),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Ketuk tuts di bawah (Mode Getar)', 
              style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _notes.length,
                itemBuilder: (context, i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: SizedBox(
                      height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: i % 2 == 0 ? Colors.white : Colors.black87,
                          foregroundColor: i % 2 == 0 ? Colors.black : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide(color: Colors.grey.shade400),
                          ),
                        ),
                        onPressed: () => _playSound(_notes[i]),
                        child: Text(_labels[i], style: const TextStyle(fontSize: 20)),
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
