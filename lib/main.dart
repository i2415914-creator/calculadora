import 'package:flutter/material.dart';
import 'package:flutter_application_1/buttons.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Elescano Solis',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 58, 183, 183),
        ),
      ),
      home: const MyHomePage(title: 'Calculadora'),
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
  final TextEditingController _ctrlDisplay = TextEditingController(text: "");

  double aux1 = 0;
  double aux2 = 0;
  String operacion = "";

  void setAUX1(String sim) {
    operacion = sim;
    aux1 = double.parse(_ctrlDisplay.text);
    _ctrlDisplay.text = "";
  }

  void setAUX2() {
    aux2 = double.parse(_ctrlDisplay.text);
    _ctrlDisplay.text = "";
  }

  void Calcular() {
    double resultado = 0;

    if (operacion == "+") {
      resultado = aux1 + aux2;
    } else if (operacion == "-") {
      resultado = aux1 - aux2;
    } else if (operacion == "x") {
      resultado = aux1 * aux2;
    }else if (operacion == "/") {
      resultado = aux1 / aux2;
    }

    _ctrlDisplay.text = "$resultado";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      /// APPBAR
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(widget.title),
        centerTitle: true,
      ),
      extendBodyBehindAppBar: true,

      /// FONDO
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFBEE7E8),
              Color(0xFF4FA3A5),
            ],
          ),
        ),
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 100),

              /// DISPLAY
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _ctrlDisplay,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                  ),
                ),
              ),

              const Spacer(),

              /// FILA 7 8 9
              Row(
                children: [
                  BtnLight(numero: '7', onClick: (n) {
                    _ctrlDisplay.text += n;
                  }),
                  BtnLight(numero: '8', onClick: (n) {
                    _ctrlDisplay.text += n;
                  }),
                  BtnLight(numero: '9', onClick: (n) {
                    _ctrlDisplay.text += n;
                  }),
                  ElevatedButton(
                    onPressed: () => setAUX1("+"),
                    child: const Text("+"),
                  ),
                ],
              ),

              /// FILA 4 5 6
              Row(
                children: [
                  BtnLight(numero: '4', onClick: (n) {
                    _ctrlDisplay.text += n;
                  }),
                  BtnLight(numero: '5', onClick: (n) {
                    _ctrlDisplay.text += n;
                  }),
                  BtnLight(numero: '6', onClick: (n) {
                    _ctrlDisplay.text += n;
                  }),
                  ElevatedButton(
                    onPressed: () => setAUX1("-"),
                    child: const Text("-"),
                  ),
                ],
              ),

              /// FILA 1 2 3
              Row(
                children: [
                  BtnLight(numero: '1', onClick: (n) {
                    _ctrlDisplay.text += n;
                  }),
                  BtnLight(numero: '2', onClick: (n) {
                    _ctrlDisplay.text += n;
                  }),
                  BtnLight(numero: '3', onClick: (n) {
                    _ctrlDisplay.text += n;
                  }),
                  ElevatedButton(
                    onPressed: () => setAUX1("x"),
                    child: const Text("x"),
                  ),
                ],
              ),

              /// FILA FINAL
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () => setAUX1("/"),
                    child: const Text("/"),
                  ),
                  BtnLight(numero: '0', onClick: (n) {
                    _ctrlDisplay.text += n;
                  }),
                  BtnDark(simbolo: '.'),
                  ElevatedButton(
                    onPressed: () {
                      setAUX2();
                      Calcular();
                    },
                    child: const Text("="),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
