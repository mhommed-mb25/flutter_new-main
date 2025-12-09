import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
      ),
      home: SebhaPage(),
    );
  }
}

class SebhaPage extends StatefulWidget {
  @override
  _SebhaPageState createState() => _SebhaPageState();
}

class _SebhaPageState extends State<SebhaPage> {
  int _s1 = 0, _s2 = 0, _s3 = 0;
  final int _max = 33;

  void _inc(int type) {
    setState(() {
      if (type == 1 && _s1 < _max) _s1++;
      if (type == 2 && _s2 < _max) _s2++;
      if (type == 3 && _s3 < _max) _s3++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('سبحة')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _card('سبحان الله', _s1, () => _inc(1)),
            SizedBox(height: 12),
            _card('الحمد لله', _s2, () => _inc(2)),
            SizedBox(height: 12),
            _card('الله أكبر', _s3, () => _inc(3)),
          ],
        ),
      ),
    );
  }

  Widget _card(String label, int count, VoidCallback onPressed) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blueAccent),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Center(
                child: Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text('$count / $_max', style: TextStyle(fontSize: 16)),
            ),
            SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.orange),
                borderRadius: BorderRadius.circular(6),
              ),
              child: ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  splashFactory: NoSplash.splashFactory,
                  shadowColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                ),
                child: Text('تسبيح', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}