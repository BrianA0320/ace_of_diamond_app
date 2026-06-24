import 'package:flutter/material.dart';

class JuegoView extends StatefulWidget {
  const JuegoView({final Key? key}) : super(key: key);

  @override
  State<JuegoView> createState() => _JuegoViewState();
}

class _JuegoViewState extends State<JuegoView> {
  int _preguntaActual = 0;
  int _puntuacion = 0;
  bool _juegoTerminado = false;
  int? _opcionSeleccionada;
  bool _respondido = false;

  final List<Map<String, dynamic>> _preguntas = [
    {
      'pregunta': '¿Qué tipo de lanzador (Pitcher) es el protagonista Eijun Sawamura?',
      'opciones': ['Abridor Derecho', 'Cerrador (Closer) Zurdo', 'Abridor Zurdo con movimientos erráticos', 'Receptor Star'],
      'correcta': 2,
    },
    {
      'pregunta': '¿Qué función cumple la métrica "WHIP" en las estadísticas que analiza un receptor como Miyuki?',
      'opciones': [
        'Mide las carreras empujadas (RBI)',
        'Mide los bases por bolas e hits permitidos por entrada',
        'Mide el porcentaje de bases alcanzadas (OBP)',
        'Mide los jonrones totales'
      ],
      'correcta': 1,
    },
    {
      'pregunta': '¿Cuál es la principal característica de los lanzamientos de Satoru Furuya, el gran rival en Seidou?',
      'opciones': ['Lanzamientos lentos con curva', 'Rectas de poder de alta velocidad', 'Bolas de nudillos', 'Cambios de velocidad'],
      'correcta': 1,
    },
    {
      'pregunta': '¿Qué rol de relevista se encarga de lanzar en la 8va entrada para preparar el camino al Closer?',
      'opciones': ['Setup Man', 'Mop-up Pitcher', 'Middle Reliever', 'Opener'],
      'correcta': 0,
    }
  ];

  void _verificarRespuesta(final int index) {
    if (_respondido) return;

    setState(() {
      _opcionSeleccionada = index;
      _respondido = true;
      if (index == _preguntas[_preguntaActual]['correcta']) {
        _puntuacion++;
      }
    });
  }

  void _siguientePregunta() {
    setState(() {
      if (_preguntaActual < _preguntas.length - 1) {
        _preguntaActual++;
        _opcionSeleccionada = null;
        _respondido = false;
      } else {
        _juegoTerminado = true;
      }
    });
  }

  void _reiniciarJuego() {
    setState(() {
      _preguntaActual = 0;
      _puntuacion = 0;
      _juegoTerminado = false;
      _opcionSeleccionada = null;
      _respondido = false;
    });
  }

  @override
  Widget build(final BuildContext context) {
    if (_juegoTerminado) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.emoji_events, size: 80, color: Colors.amber),
                  const SizedBox(height: 20),
                  const Text(
                    '¡Juego Terminado!',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Tu puntuación: $_puntuacion / ${_preguntas.length}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton.icon(
                    onPressed: _reiniciarJuego,
                    icon: const Icon(Icons.refresh, color: Colors.white),
                    label: const Text('Jugar de Nuevo', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0D47A1),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      );
    }

    final preguntaActualMap = _preguntas[_preguntaActual];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Marcador de Progreso
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Pregunta: ${_preguntaActual + 1}/${_preguntas.length}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
                Text(
                  'Score: $_puntuacion',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amber),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Tarjeta de la Pregunta
            Card(
              elevation: 4,
              color: const Color(0xFF0D47A1),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  preguntaActualMap['pregunta'] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Opciones de Respuesta
            ...(preguntaActualMap['opciones'] as List<String>).asMap().entries.map((entry) {
              final int index = entry.key;
              final String opcion = entry.value;

              Color buttonColor = Colors.white;
              Color textColor = Colors.black87;

              if (_respondido) {
                if (index == preguntaActualMap['correcta']) {
                  buttonColor = Colors.green.shade100;
                  textColor = Colors.green.shade900;
                } else if (_opcionSeleccionada == index) {
                  buttonColor = Colors.red.shade100;
                  textColor = Colors.red.shade900;
                }
              }

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0),
                child: OutlinedButton(
                  onPressed: () => _verificarRespuesta(index),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: buttonColor,
                    side: BorderSide(
                      color: _respondido && index == preguntaActualMap['correcta']
                          ? Colors.green
                          : const Color(0xFF0D47A1).withOpacity(0.3),
                      width: 1.5,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      opcion,
                      style: TextStyle(fontSize: 15, color: textColor, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              );
            }).toList(),

            const SizedBox(height: 30),

            // Botón de Siguiente Pregunta
            if (_respondido)
              ElevatedButton(
                onPressed: _siguientePregunta,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D47A1),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text(
                  _preguntaActual == _preguntas.length - 1 ? 'Ver Resultado' : 'Siguiente Pregunta',
                  style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
          ],
        ),
      ),
    );
  }
}