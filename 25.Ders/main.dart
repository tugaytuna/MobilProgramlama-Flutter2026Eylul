import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'İlk Proje',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 255, 93, 242),
        ),
      ),
      home: const MyHomePage(title: 'İlk Proje Kasım'),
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
  final TextEditingController controller1 = TextEditingController();
  String metin = ".";
  String sehir = "İstanbul";
  List<String> sehirler = [
    "İstanbul",
    "İzmir",
    "Ankara",
    "Bursa",
    "Antalya",
    "Adana",
    "Trabzon",
    "Samsun",
    "Konya",
    "Kayseri",
  ];
  String? secilenSehir = "Seçiniz...";

  void _besarttir() {
    setState(() {
      _counter += 5;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.cloud_download),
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

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Proje 1"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('Butona tıklandı. Sayaç:'),
            Text(
              '$_counter',
              style: TextStyle(
                color: Color.fromARGB(255, 25, 54, 50),
                fontSize: 34,
                fontWeight: FontWeight(800),
                decoration: TextDecoration.underline,
              ),
            ),
            Text(
              metin,
              style: TextStyle(color: Color.fromARGB(255, 0, 132, 255)),
            ),
            TextField(
              controller: controller1,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'isim soyisim',
                hintText: 'bilgilerinizi giriniz...',
              ),
              textAlign: TextAlign.center,
            ),

            DropdownButton<String>(
              value: secilenSehir,
              items: ((sehirler..sort())..add("Seçiniz...")).map((eleman) {
                return DropdownMenuItem<String>(
                  child: Text(eleman),
                  value: eleman,
                );
              }).toList(),
              onChanged: (secilen) {
                setState(() {
                  secilenSehir = secilen;
                });
              },
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (secilenSehir == "Seçiniz...") {
                    metin = controller1.text + " - " + "Şehir Belirtilmedi!";
                  } else {
                    metin = controller1.text + " - " + secilenSehir!;
                  }
                });
              },
              child: Text("Gönder!"),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _counter += 1;
          });
        },
        tooltip: 'Increment',
        child: const Icon(Icons.navigation),
        foregroundColor: Color.fromARGB(255, 255, 255, 255),
        backgroundColor: Color.fromARGB(255, 0, 0, 0),
      ),
    );
  }
}
