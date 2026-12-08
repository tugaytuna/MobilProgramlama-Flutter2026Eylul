import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'İlk Proje Title',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 237, 97, 255),
        ),
      ),
      home: const MyHomePage(title: 'İlk Projem'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("AppBar Title"),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.check_circle),
            tooltip: 'İndir',
            onPressed: () {
              setState(() {
                _counter = 0;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Dosya indiriliyor...')),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text(
              'Şu kadar tıklanız:',
              style: TextStyle(color: Colors.blue, fontSize: 20),
            ),
            Text(
              '$_counter',
              style: TextStyle(
                color: Colors.black,
                fontSize: 44,
                fontWeight: FontWeight.w600,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _counter += 10;
                });
              },
              child: Text("Tıkla!"),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Arttır',
        child: const Icon(Icons.circle),
      ),
    );
  }
}
