import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const AplicacionCalculadora());
}

class AplicacionCalculadora extends StatelessWidget {
  const AplicacionCalculadora({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora',
      theme: ThemeData(useMaterial3: false, fontFamily: 'ProductSans'),
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class TemaCasio {
  final Color fondoSuperior;
  final Color fondoInferior;
  final Color colorBotones;
  final Color colorBotonAC;
  final Color colorBordeBoton;
  final Color sombraExterior;
  final Color sombraInterior;
  final Color fondoLCD;
  final Color textoLCD;
  final Color textoBotones;

  const TemaCasio({
    required this.fondoSuperior,
    required this.fondoInferior,
    required this.colorBotones,
    required this.colorBotonAC,
    required this.colorBordeBoton,
    required this.sombraExterior,
    required this.sombraInterior,
    required this.fondoLCD,
    required this.textoLCD,
    required this.textoBotones,
  });
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  // Variables principales
  String pantalla = '0';
  String resultadoVista = '';
  List<String> historial = [];

  // Temas Casio (se cambia con el botón Play)
  int indiceTema = 4;
  static const List<TemaCasio> temasCasio = [
    // Negro
    TemaCasio(
      fondoSuperior: Color.fromARGB(255, 22, 24, 33),
      fondoInferior: Color.fromARGB(255, 42, 45, 58),
      colorBotones: Color.fromARGB(255, 42, 45, 58),
      colorBotonAC: Color.fromARGB(255, 25, 27, 34),
      colorBordeBoton: Color.fromARGB(120, 200, 205, 220),
      sombraExterior: Color.fromARGB(210, 9, 10, 14),
      sombraInterior: Color.fromARGB(130, 78, 85, 105),
      fondoLCD: Color.fromARGB(255, 199, 232, 214),
      textoLCD: Color.fromARGB(255, 0, 0, 0),
      textoBotones: Colors.white,
    ),
    // Turquesa
    TemaCasio(
      fondoSuperior: Color.fromARGB(255, 11, 137, 131),
      fondoInferior: Color.fromARGB(255, 35, 185, 176),
      colorBotones: Color.fromARGB(255, 35, 185, 176),
      colorBotonAC: Color.fromARGB(255, 20, 126, 120),
      colorBordeBoton: Color.fromARGB(120, 225, 255, 250),
      sombraExterior: Color.fromARGB(170, 4, 95, 90),
      sombraInterior: Color.fromARGB(120, 168, 255, 247),
      fondoLCD: Color.fromARGB(255, 201, 236, 224),
      textoLCD: Color.fromARGB(255, 0, 0, 0),
      textoBotones: Colors.white,
    ),
    // Celeste
    TemaCasio(
      fondoSuperior: Color.fromARGB(255, 132, 166, 198),
      fondoInferior: Color.fromARGB(255, 183, 210, 233),
      colorBotones: Color.fromARGB(255, 161, 195, 223),
      colorBotonAC: Color.fromARGB(255, 119, 163, 194),
      colorBordeBoton: Color.fromARGB(120, 240, 250, 255),
      sombraExterior: Color.fromARGB(140, 70, 109, 138),
      sombraInterior: Color.fromARGB(140, 236, 249, 255),
      fondoLCD: Color.fromARGB(255, 211, 238, 228),
      textoLCD: Color.fromARGB(255, 0, 0, 0),
      textoBotones: Color.fromARGB(255, 40, 52, 67),
    ),
    // Rosado
    TemaCasio(
      fondoSuperior: Color.fromARGB(255, 221, 161, 184),
      fondoInferior: Color.fromARGB(255, 240, 191, 210),
      colorBotones: Color.fromARGB(255, 234, 181, 203),
      colorBotonAC: Color.fromARGB(255, 209, 123, 165),
      colorBordeBoton: Color.fromARGB(120, 255, 240, 247),
      sombraExterior: Color.fromARGB(145, 149, 92, 121),
      sombraInterior: Color.fromARGB(140, 255, 233, 244),
      fondoLCD: Color.fromARGB(255, 221, 239, 229),
      textoLCD: Color.fromARGB(255, 0, 0, 0),
      textoBotones: Color.fromARGB(255, 82, 50, 64),
    ),
    // Púrpura (actual)
    TemaCasio(
      fondoSuperior: Color.fromARGB(255, 50, 26, 108),
      fondoInferior: Color.fromARGB(255, 71, 49, 150),
      colorBotones: Color.fromARGB(255, 71, 49, 150),
      colorBotonAC: Color.fromARGB(255, 42, 36, 61),
      colorBordeBoton: Color.fromARGB(109, 250, 250, 250),
      sombraExterior: Color.fromARGB(227, 30, 1, 104),
      sombraInterior: Color.fromARGB(255, 34, 0, 92),
      fondoLCD: Color.fromARGB(255, 199, 232, 214),
      textoLCD: Color.fromARGB(255, 0, 0, 0),
      textoBotones: Colors.white,
    ),
    // Rojo
    TemaCasio(
      fondoSuperior: Color.fromARGB(255, 186, 45, 100),
      fondoInferior: Color.fromARGB(255, 233, 66, 132),
      colorBotones: Color.fromARGB(255, 233, 66, 132),
      colorBotonAC: Color.fromARGB(255, 167, 37, 90),
      colorBordeBoton: Color.fromARGB(115, 255, 224, 236),
      sombraExterior: Color.fromARGB(170, 120, 27, 68),
      sombraInterior: Color.fromARGB(130, 255, 178, 206),
      fondoLCD: Color.fromARGB(255, 206, 236, 221),
      textoLCD: Color.fromARGB(255, 0, 0, 0),
      textoBotones: Colors.white,
    ),
    // Naranja
    TemaCasio(
      fondoSuperior: Color.fromARGB(255, 223, 120, 25),
      fondoInferior: Color.fromARGB(255, 255, 159, 44),
      colorBotones: Color.fromARGB(255, 255, 159, 44),
      colorBotonAC: Color.fromARGB(255, 217, 104, 58),
      colorBordeBoton: Color.fromARGB(120, 255, 237, 206),
      sombraExterior: Color.fromARGB(170, 156, 80, 18),
      sombraInterior: Color.fromARGB(130, 255, 212, 151),
      fondoLCD: Color.fromARGB(255, 220, 238, 228),
      textoLCD: Color.fromARGB(255, 0, 0, 0),
      textoBotones: Color.fromARGB(255, 82, 43, 17),
    ),
    // Blanco
    TemaCasio(
      fondoSuperior: Color.fromARGB(255, 205, 205, 214),
      fondoInferior: Color.fromARGB(255, 238, 238, 244),
      colorBotones: Color.fromARGB(255, 228, 228, 236),
      colorBotonAC: Color.fromARGB(255, 165, 165, 179),
      colorBordeBoton: Color.fromARGB(135, 255, 255, 255),
      sombraExterior: Color.fromARGB(110, 125, 125, 140),
      sombraInterior: Color.fromARGB(145, 255, 255, 255),
      fondoLCD: Color.fromARGB(255, 218, 239, 229),
      textoLCD: Color.fromARGB(255, 0, 0, 0),
      textoBotones: Color.fromARGB(255, 78, 78, 94),
    ),
    // Lima
    TemaCasio(
      fondoSuperior: Color.fromARGB(255, 144, 165, 15),
      fondoInferior: Color.fromARGB(255, 189, 212, 20),
      colorBotones: Color.fromARGB(255, 189, 212, 20),
      colorBotonAC: Color.fromARGB(255, 92, 145, 37),
      colorBordeBoton: Color.fromARGB(120, 244, 255, 209),
      sombraExterior: Color.fromARGB(170, 92, 110, 10),
      sombraInterior: Color.fromARGB(130, 227, 247, 126),
      fondoLCD: Color.fromARGB(255, 219, 238, 228),
      textoLCD: Color.fromARGB(255, 0, 0, 0),
      textoBotones: Color.fromARGB(255, 62, 78, 12),
    ),
    // Azul
    TemaCasio(
      fondoSuperior: Color.fromARGB(255, 8, 96, 151),
      fondoInferior: Color.fromARGB(255, 24, 145, 209),
      colorBotones: Color.fromARGB(255, 24, 145, 209),
      colorBotonAC: Color.fromARGB(255, 2, 80, 142),
      colorBordeBoton: Color.fromARGB(120, 205, 240, 255),
      sombraExterior: Color.fromARGB(170, 8, 63, 108),
      sombraInterior: Color.fromARGB(130, 157, 220, 255),
      fondoLCD: Color.fromARGB(255, 209, 236, 225),
      textoLCD: Color.fromARGB(255, 0, 0, 0),
      textoBotones: Colors.white,
    ),
  ];

  TemaCasio get temaActual => temasCasio[indiceTema];

  Color get fondoPrincipal => temaActual.fondoSuperior;
  Color get fondoSuperior => temaActual.fondoSuperior;
  Color get fondoInferior => temaActual.fondoInferior;
  Color get colorBotones => temaActual.colorBotones;
  Color get colorBotonesAC => temaActual.colorBotonAC;
  Color get colorBordeBoton => temaActual.colorBordeBoton;
  Color get colorSombraBotonExterior => temaActual.sombraExterior;
  Color get colorSombraBotonInterior => temaActual.sombraInterior;
  Color get fondoLCDCasio => temaActual.fondoLCD;
  Color get colorTextoLCD => temaActual.textoLCD;
  Color get colorTextoBotones => temaActual.textoBotones;

  double get tamanoTextoTecla => 50;
  int get pesoTextoTecla => 100;

  // Agregar número a pantalla LCD
  void agregarAlaPantalla(String valor) {
    setState(() {
      final ultimo = pantalla.isNotEmpty ? pantalla[pantalla.length - 1] : '';

      if (pantalla == '0' && valor != '.' && !esOperador(valor)) {
        pantalla = valor;
      } else if (esOperador(valor)) {
        if (pantalla == '0' && valor != '-') {
          return;
        }
        if (esOperador(ultimo)) {
          pantalla = '${pantalla.substring(0, pantalla.length - 1)}$valor';
        } else {
          pantalla += valor;
        }
      } else {
        pantalla += valor;
      }

      _actualizarVistaPrevia();
    });
  }

  // Agregar parentesis inteligente: decide si abrir o cerrar según contexto actual
  void agregarParentesisInteligente() {
    setState(() {
      final abiertos = '('.allMatches(pantalla).length;
      final cerrados = ')'.allMatches(pantalla).length;
      final ultimo = pantalla.isNotEmpty ? pantalla[pantalla.length - 1] : '';
      final debeAbrir = pantalla == '0' || esOperador(ultimo) || ultimo == '(';

      final parentesis = (abiertos == cerrados || debeAbrir) ? '(' : ')';

      if (pantalla == '0') {
        pantalla = parentesis;
      } else {
        pantalla += parentesis;
      }

      _actualizarVistaPrevia();
    });
  }

  // Limpiar todo
  void limpiarTodo() {
    setState(() {
      pantalla = '0';
      resultadoVista = '';
    });
  }

  // Eliminar último dígito
  void eliminarUltimo() {
    setState(() {
      if (pantalla.length > 1) {
        pantalla = pantalla.substring(0, pantalla.length - 1);
      } else {
        pantalla = '0';
      }
      _actualizarVistaPrevia();
    });
  }

  // Cambiar signo
  void cambiarSigno() {
    setState(() {
      if (pantalla != '0') {
        if (pantalla.startsWith('-')) {
          pantalla = pantalla.substring(1);
        } else {
          pantalla = '-$pantalla';
        }
      }
      _actualizarVistaPrevia();
    });
  }

  // Raíz cuadrada
  void calcularRaizCuadrada() {
    try {
      double valor = double.parse(pantalla);
      if (valor < 0) throw Exception('Raíz negativa');
      setState(() {
        pantalla = formatearNumero(math.sqrt(valor));
        _actualizarVistaPrevia();
      });
    } catch (e) {
      setState(() {
        pantalla = 'Error';
      });
    }
  }

  // Porcentaje
  void calcularPorcentaje() {
    try {
      final expresion = _balancearParentesis(
        pantalla.replaceAll('×', '*').replaceAll('÷', '/'),
      );

      final valor = expresion.contains(RegExp(r'[+\-*/()]'))
          ? evaluarOperacion(expresion)
          : double.parse(expresion);

      setState(() {
        pantalla = formatearNumero(valor / 100);
        _actualizarVistaPrevia();
      });
    } catch (e) {
      setState(() {
        pantalla = 'Error';
      });
    }
  }

  // Cambiar tema (botón play)
  void cambiarTema() {
    setState(() {
      indiceTema = (indiceTema + 1) % temasCasio.length;
    });
  }

  // Evaluar expresión
  void evaluarExpresion() {
    try {
      String expresion = pantalla.replaceAll('×', '*').replaceAll('÷', '/');
      expresion = _balancearParentesis(expresion);

      double resultado = evaluarOperacion(expresion);

      setState(() {
        historial.add('$pantalla = ${formatearNumero(resultado)}');
        pantalla = formatearNumero(resultado);
        resultadoVista = '';
      });
    } catch (e) {
      setState(() {
        pantalla = 'Error';
      });
    }
  }

  // Formatear número
  String formatearNumero(double valor) {
    if (valor.isInfinite || valor.isNaN) return 'Error';
    if (valor == valor.toInt()) {
      return valor.toInt().toString();
    }
    return valor
        .toStringAsFixed(10)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  // Evaluar operación matemática
  double evaluarOperacion(String expresion) {
    final tokens = tokenizar(expresion);
    final rpn = convertirAPostfijo(tokens);
    return evaluarPostfijo(rpn);
  }

  // Tokenizar
  List<String> tokenizar(String expr) {
    final tokens = <String>[];
    String num = '';

    for (var char in expr.split('')) {
      if (char.contains(RegExp(r'[\d.]'))) {
        num += char;
      } else if ('+-*/()'.contains(char)) {
        if (num.isNotEmpty) tokens.add(num);

        // Menos unario
        if (char == '-' && (tokens.isEmpty || '+-*/('.contains(tokens.last))) {
          tokens.add('u-');
        } else {
          tokens.add(char);
        }

        num = '';
      }
    }

    if (num.isNotEmpty) tokens.add(num);
    return tokens;
  }

  List<String> convertirAPostfijo(List<String> tokens) {
    final salida = <String>[];
    final operadores = <String>[];

    for (final token in tokens) {
      if (_esNumero(token)) {
        salida.add(token);
      } else if (token == '(') {
        operadores.add(token);
      } else if (token == ')') {
        while (operadores.isNotEmpty && operadores.last != '(') {
          salida.add(operadores.removeLast());
        }
        if (operadores.isEmpty) {
          throw Exception('Parentesis desbalanceados');
        }
        operadores.removeLast();
      } else {
        while (operadores.isNotEmpty &&
            operadores.last != '(' &&
            (_precedencia(operadores.last) > _precedencia(token) ||
                (_precedencia(operadores.last) == _precedencia(token) &&
                    token != 'u-'))) {
          salida.add(operadores.removeLast());
        }
        operadores.add(token);
      }
    }

    while (operadores.isNotEmpty) {
      final op = operadores.removeLast();
      if (op == '(' || op == ')') {
        throw Exception('Parentesis desbalanceados');
      }
      salida.add(op);
    }

    return salida;
  }

  double evaluarPostfijo(List<String> tokens) {
    final pila = <double>[];

    for (final token in tokens) {
      if (_esNumero(token)) {
        pila.add(double.parse(token));
      } else if (token == 'u-') {
        if (pila.isEmpty) throw Exception('Expresion invalida');
        pila.add(-pila.removeLast());
      } else {
        if (pila.length < 2) throw Exception('Expresion invalida');
        final b = pila.removeLast();
        final a = pila.removeLast();

        switch (token) {
          case '+':
            pila.add(a + b);
            break;
          case '-':
            pila.add(a - b);
            break;
          case '*':
            pila.add(a * b);
            break;
          case '/':
            pila.add(a / b);
            break;
          default:
            throw Exception('Operador no soportado');
        }
      }
    }

    if (pila.length != 1) throw Exception('Expresion invalida');
    return pila.single;
  }

  int _precedencia(String operador) {
    switch (operador) {
      case 'u-':
        return 3;
      case '*':
      case '/':
        return 2;
      case '+':
      case '-':
        return 1;
      default:
        return 0;
    }
  }

  bool _esNumero(String token) => double.tryParse(token) != null;

  String _balancearParentesis(String expresion) {
    final abiertos = '('.allMatches(expresion).length;
    final cerrados = ')'.allMatches(expresion).length;
    if (abiertos > cerrados) {
      return expresion + ')' * (abiertos - cerrados);
    }
    return expresion;
  }

  void _actualizarVistaPrevia() {
    try {
      final expresion = _balancearParentesis(
        pantalla.replaceAll('×', '*').replaceAll('÷', '/'),
      );

      if (!expresion.contains(RegExp(r'[+\-*/()]'))) {
        resultadoVista = '';
        return;
      }

      final valor = evaluarOperacion(expresion);
      resultadoVista = formatearNumero(valor);
    } catch (_) {
      resultadoVista = '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondoPrincipal,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: fondoSuperior,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header con 3 puntitos horizontales e historial
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          _construirPuntito(),
                          const SizedBox(width: 6),
                          _construirPuntito(),
                          const SizedBox(width: 6),
                          _construirPuntito(),
                        ],
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.history,
                          color: colorTextoBotones,
                          size: 22,
                        ),
                        onPressed: _mostrarHistorial,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Pantalla LCD
                  _construirPantallaLCD(),
                  const SizedBox(height: 12),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: fondoInferior,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(26),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.22),
                      blurRadius: 12,
                      offset: const Offset(0, -4),
                    ),
                    BoxShadow(
                      color: Colors.white.withValues(alpha: 0.1),
                      blurRadius: 2,
                      offset: const Offset(0, -1),
                    ),
                  ],
                ),
                padding: EdgeInsets.fromLTRB(
                  14,
                  10,
                  14,
                  MediaQuery.of(context).padding.bottom + 6,
                ),
                child: Align(
                  alignment: const Alignment(0, 0.14),
                  child: _construirTeclado(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Puntos de configuración (para configurar en futuro)
  Widget _construirPuntito() {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colorTextoBotones.withValues(alpha: 0.55),
      ),
    );
  }

  // Pantalla LCD
  Widget _construirPantallaLCD() {
    return Container(
      width: double.infinity,
      height: 200,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: fondoLCDCasio,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF9BB8AA), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              pantalla,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontFamily: 'GoogleSans',
                color: colorTextoLCD,
                fontSize: 75,
                fontWeight: FontWeight.w500,
                height: 1.05,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            resultadoVista,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: 'GoogleSans',
              color: Colors.redAccent.withValues(alpha: 0.8),
              fontSize: 45,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  // Teclado completo
  Widget _construirTeclado() {
    const double altoBoton = 75;
    const double separacion = 10;
    const double separacionVertical = 10;
    const double separacionFila1y2 = 36;
    final double altoMasDosFilas = (altoBoton * 2) + separacion;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Fila 1: Botones pequeños (Play, √, %, ⌫)
        Row(
          children: [
            Expanded(
              child: _botonPequenoWidget(
                Icon(
                  Icons.play_arrow_rounded,
                  color: colorTextoBotones,
                  size: 24,
                ),
                cambiarTema,
              ),
            ),
            const SizedBox(width: separacion),
            Expanded(
              child: _botonPequenoWidget(
                Text('√', style: _estiloTextoTecla(tamano: 24)),
                calcularRaizCuadrada,
              ),
            ),
            const SizedBox(width: separacion),
            Expanded(
              child: _botonPequenoWidget(
                Text('%', style: _estiloTextoTecla(tamano: 24)),
                calcularPorcentaje,
              ),
            ),
            const SizedBox(width: separacion),
            Expanded(
              child: _botonPequenoWidget(
                Icon(
                  Icons.backspace_outlined,
                  color: colorTextoBotones,
                  size: 21,
                ),
                eliminarUltimo,
              ),
            ),
          ],
        ),
        const SizedBox(height: separacionFila1y2),

        // Fila 2: AC, +/-, (), ÷
        Row(
          children: [
            Expanded(child: _botonNormal('AC', limpiarTodo, esAC: true)),
            const SizedBox(width: separacion),
            Expanded(child: _botonNormal('+/-', cambiarSigno, esAC: false)),
            const SizedBox(width: separacion),
            Expanded(
              child: _botonNormal(
                '( )',
                agregarParentesisInteligente,
                esAC: false,
              ),
            ),
            const SizedBox(width: separacion),
            Expanded(
              child: _botonNormal(
                '÷',
                () => agregarAlaPantalla('÷'),
                esAC: false,
              ),
            ),
          ],
        ),
        const SizedBox(height: separacionVertical),

        // Fila 3: 7,8,9,×
        Row(
          children: [
            Expanded(child: _botonNumero('7', () => agregarAlaPantalla('7'))),
            const SizedBox(width: separacion),
            Expanded(child: _botonNumero('8', () => agregarAlaPantalla('8'))),
            const SizedBox(width: separacion),
            Expanded(child: _botonNumero('9', () => agregarAlaPantalla('9'))),
            const SizedBox(width: separacion),
            Expanded(child: _botonNumero('×', () => agregarAlaPantalla('×'))),
          ],
        ),
        const SizedBox(height: separacionVertical),

        // Fila 4: 4,5,6,-
        Row(
          children: [
            Expanded(child: _botonNumero('4', () => agregarAlaPantalla('4'))),
            const SizedBox(width: separacion),
            Expanded(child: _botonNumero('5', () => agregarAlaPantalla('5'))),
            const SizedBox(width: separacion),
            Expanded(child: _botonNumero('6', () => agregarAlaPantalla('6'))),
            const SizedBox(width: separacion),
            Expanded(child: _botonNumero('-', () => agregarAlaPantalla('-'))),
          ],
        ),
        const SizedBox(height: separacionVertical),

        // Bloque final: + ocupa verticalmente las dos ultimas filas
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _botonNumero('1', () => agregarAlaPantalla('1')),
                      ),
                      const SizedBox(width: separacion),
                      Expanded(
                        child: _botonNumero('2', () => agregarAlaPantalla('2')),
                      ),
                      const SizedBox(width: separacion),
                      Expanded(
                        child: _botonNumero('3', () => agregarAlaPantalla('3')),
                      ),
                    ],
                  ),
                  const SizedBox(height: separacion),
                  Row(
                    children: [
                      Expanded(
                        child: _botonNumero('0', () => agregarAlaPantalla('0')),
                      ),
                      const SizedBox(width: separacion),
                      Expanded(
                        child: _botonNumero('.', () => agregarAlaPantalla('.')),
                      ),
                      const SizedBox(width: separacion),
                      Expanded(child: _botonNumero('=', evaluarExpresion)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: separacion),
            Expanded(
              child: SizedBox(height: altoMasDosFilas, child: _botonMasAlto()),
            ),
          ],
        ),
      ],
    );
  }

  // Botones pequeños (primera fila)
  Widget _botonPequenoWidget(Widget contenido, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: 44,
        decoration: _decoracionBoton(colorBotones, radio: 20),
        child: Center(child: contenido),
      ),
    );
  }

  // Botones (AC, +/-, (), ÷)
  Widget _botonNormal(
    String etiqueta,
    VoidCallback onPressed, {
    required bool esAC,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: 75,
        decoration: _decoracionBoton(
          esAC ? colorBotonesAC : colorBotones,
          radio: 20,
        ),
        child: Center(
          child: Text(
            etiqueta,
            style: _estiloTextoTecla(tamano: tamanoTextoTecla),
          ),
        ),
      ),
    );
  }

  // Botones numéricos
  Widget _botonNumero(String etiqueta, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: 75,
        decoration: _decoracionBoton(colorBotones, radio: 20),
        child: Center(
          child: Text(
            etiqueta,
            style: _estiloTextoTecla(tamano: tamanoTextoTecla),
          ),
        ),
      ),
    );
  }

  // Botón + alto (2 filas)
  Widget _botonMasAlto() {
    return GestureDetector(
      onTap: () => agregarAlaPantalla('+'),
      child: Container(
        decoration: _decoracionBoton(colorBotones, radio: 20),
        child: Center(
          child: Text(
            '+',
            style: _estiloTextoTecla(tamano: tamanoTextoTecla + 7),
          ),
        ),
      ),
    );
  }

  TextStyle _estiloTextoTecla({required double tamano}) {
    return TextStyle(
      fontFamily: 'ProductSans',
      color: colorTextoBotones,
      fontSize: tamano,
      fontWeight: _fontWeightDesdeNumero(pesoTextoTecla),
      height: 1,
      letterSpacing: 0.2,
    );
  }

  FontWeight _fontWeightDesdeNumero(int valor) {
    if (valor <= 100) return FontWeight.w100;
    if (valor <= 200) return FontWeight.w200;
    if (valor <= 300) return FontWeight.w300;
    if (valor <= 400) return FontWeight.w400;
    if (valor <= 500) return FontWeight.w500;
    if (valor <= 600) return FontWeight.w600;
    if (valor <= 700) return FontWeight.w700;
    if (valor <= 800) return FontWeight.w800;
    return FontWeight.w900;
  }

  // Estilos de botones con sombras y bordes
  BoxDecoration _decoracionBoton(Color colorBase, {required double radio}) {
    return BoxDecoration(
      color: colorBase,
      borderRadius: BorderRadius.circular(radio),
      border: Border.all(color: colorBordeBoton, width: 1.2),
      boxShadow: [
        BoxShadow(
          color: colorSombraBotonExterior,
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
        BoxShadow(
          color: colorSombraBotonInterior,
          blurRadius: 1,
          offset: const Offset(0, -1),
        ),
      ],
    );
  }

  // Mostrar historial (para futuro)
  void _mostrarHistorial() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        color: fondoPrincipal,
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Historial',
                style: TextStyle(
                  fontFamily: 'ProductSans',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: colorTextoBotones,
                ),
              ),
            ),
            if (historial.isEmpty)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Sin historial',
                  style: TextStyle(
                    fontFamily: 'ProductSans',
                    color: colorTextoBotones.withValues(alpha: 0.7),
                  ),
                ),
              )
            else
              ...historial.map(
                (item) => ListTile(
                  title: Text(
                    item,
                    style: TextStyle(
                      fontFamily: 'ProductSans',
                      color: colorTextoBotones,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Verificar si es operador
bool esOperador(String car) => '+-×÷'.contains(car);
