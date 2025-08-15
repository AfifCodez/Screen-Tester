import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ScreenTesterHomePage extends StatefulWidget {
  const ScreenTesterHomePage({super.key});

  @override
  _ScreenTesterHomePageState createState() => _ScreenTesterHomePageState();
}

class _ScreenTesterHomePageState extends State<ScreenTesterHomePage>
    with WidgetsBindingObserver {
  final int _gridColumns = 10;
  final int _gridRows = 18;

  late List<List<Color>> _gridColors;
  late List<List<DateTime?>> _lastTouchTimes;
  Timer? _colorChangeTimer;

  final AudioPlayer _audioPlayer = AudioPlayer();
  int _touchCount = 0;

  final List<Color> _untouchedColors = [
    Colors.grey[800]!,
    Colors.blueGrey,
    Colors.teal,
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeGrid();
    _startColorChangeTimer();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    // Optional: preload audio
    _audioPlayer.setSource(AssetSource('beep.mp3'));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _colorChangeTimer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    }
  }

  void _initializeGrid() {
    _gridColors = List.generate(
      _gridRows,
      (_) => List.generate(_gridColumns, (_) => _untouchedColors[0]),
    );
    _lastTouchTimes = List.generate(
      _gridRows,
      (_) => List.generate(_gridColumns, (_) => null),
    );
    _touchCount = 0;
  }

  void _startColorChangeTimer() {
    _colorChangeTimer?.cancel();
    _colorChangeTimer = Timer.periodic(const Duration(milliseconds: 500), (
      timer,
    ) {
      setState(() {
        final now = DateTime.now();
        for (int r = 0; r < _gridRows; r++) {
          for (int c = 0; c < _gridColumns; c++) {
            if (_lastTouchTimes[r][c] == null ||
                now.difference(_lastTouchTimes[r][c]!).inSeconds > 1) {
              _gridColors[r][c] = _getNextUntouchedColor(_gridColors[r][c]);
            } else {
              _gridColors[r][c] = Colors.deepPurpleAccent;
            }
          }
        }
      });
    });
  }

  Color _getNextUntouchedColor(Color currentColor) {
    int index = _untouchedColors.indexOf(currentColor);
    if (index == -1 || index + 1 >= _untouchedColors.length) {
      return _untouchedColors[0];
    }
    return _untouchedColors[index + 1];
  }

  void _handleGridTap(int row, int col) {
    setState(() {
      _touchCount++;
      _gridColors[row][col] = Colors.limeAccent;
      _lastTouchTimes[row][col] = DateTime.now();
    });
    _playBeepSound();
  }

  void _playBeepSound() async {
    try {
      await _audioPlayer.play(AssetSource('beep.mp3'));
    } catch (e) {
      print('Error playing sound: $e');
    }
  }

  void _resetScreen() {
    setState(() {
      _initializeGrid();
    });
    _startColorChangeTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My App'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white, size: 28),
            onPressed: _resetScreen,
            tooltip: 'Reset Screen',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Touches: $_touchCount',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _gridColumns,
                crossAxisSpacing: 2.0,
                mainAxisSpacing: 2.0,
              ),
              itemCount: _gridColumns * _gridRows,
              itemBuilder: (context, index) {
                final int row = index ~/ _gridColumns;
                final int col = index % _gridColumns;
                return GestureDetector(
                  onTap: () => _handleGridTap(row, col),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    color: _gridColors[row][col],
                    alignment: Alignment.center,
                    child: Text(
                      '$row,$col',
                      style: TextStyle(
                        color: _gridColors[row][col].computeLuminance() > 0.5
                            ? Colors.black54
                            : Colors.white54,
                        fontSize: 8,
                      ),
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
