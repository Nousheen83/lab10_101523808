import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CurrencyInputScreen(),
    );
  }
}

// ================= SCREEN 1 =================

class CurrencyInputScreen extends StatefulWidget {
  @override
  _CurrencyInputScreenState createState() => _CurrencyInputScreenState();
}

class _CurrencyInputScreenState extends State<CurrencyInputScreen> {

  final TextEditingController usdController = TextEditingController();
  final TextEditingController cadController = TextEditingController();

  final double rate = 1.35;

  bool isUpdating = false;

  void convertUSDtoCAD(String value) {
    if (value.isEmpty) {
      cadController.clear();
      return;
    }

    double usd = double.tryParse(value) ?? 0;

    isUpdating = true;
    cadController.text = (usd * rate).toStringAsFixed(2);
    isUpdating = false;
  }

  void convertCADtoUSD(String value) {
    if (value.isEmpty) {
      usdController.clear();
      return;
    }

    double cad = double.tryParse(value) ?? 0;

    isUpdating = true;
    usdController.text = (cad / rate).toStringAsFixed(2);
    isUpdating = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Currency Converter")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: usdController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "USD"),
              onChanged: (value) {
                if (!isUpdating) convertUSDtoCAD(value);
              },
            ),

            SizedBox(height: 20),

            TextField(
              controller: cadController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "CAD"),
              onChanged: (value) {
                if (!isUpdating) convertCADtoUSD(value);
              },
            ),

            SizedBox(height: 30),

            ElevatedButton(
              child: Text("View Summary"),
              onPressed: () {
                if (usdController.text.isEmpty || cadController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please enter a value")),
                  );
                  return;
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SummaryScreen(
                      usd: usdController.text,
                      cad: cadController.text,
                      rate: rate,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================= SCREEN 2 =================

class SummaryScreen extends StatelessWidget {

  final String usd;
  final String cad;
  final double rate;

  SummaryScreen({required this.usd, required this.cad, required this.rate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Conversion Summary")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            Text("USD: $usd", style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Text("CAD: $cad", style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Text("Rate: 1 USD = $rate CAD", style: TextStyle(fontSize: 18)),

            SizedBox(height: 30),

            ElevatedButton(
              child: Text("Go Back"),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}