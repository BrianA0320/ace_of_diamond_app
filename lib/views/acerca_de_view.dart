import 'package:flutter/material.dart';

class AcercaDeView extends StatelessWidget {
  const AcercaDeView({final Key? key}) : super(key: key);

  @override
  Widget build(final BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner Informativo Principal
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0D47A1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ace of Diamond (Daiya no Ace)',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Uno de los mejores spokon (animes de deportes) de la historia.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Sección de Datos Técnicos (Grid de Tarjetas)
            const Text(
              'Ficha Técnica',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(Icons.calendar_today, 'Temporadas', '3 Temporadas\n(Principales)'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildInfoCard(Icons.tv, 'Capítulos', '178 Episodios\n(Total General)'),
                ),
              ],
            ),
            const SizedBox(height: 25),

            // Sección de Sinopsis
            const Text(
              'Sinopsis de la Serie',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'La historia sigue a Eijun Sawamura, un lanzador zurdo con un estilo de lanzamiento muy inusual. Tras perder su último partido de secundaria debido a un lanzamiento descontrolado, decide esforzarse junto a sus compañeros para llegar al torneo nacional en la preparatoria.\n\nSin embargo, las cosas cambian cuando un cazatalentos de la prestigiosa preparatoria Seidou lo visita y le ofrece una beca tras ver su potencial en bruto. Al unirse a Seidou, Eijun se encuentra rodeado de jugadores talentosos de todo el país, incluyendo al prodigioso receptor Kazuya Miyuki y a su gran rival directo, el lanzador de poder Satoru Furuya. Juntos, el equipo luchará con sudor y lágrimas para convertirse en los campeones indiscutibles del Koshien (el torneo nacional de béisbol escolar).',
                  style: TextStyle(fontSize: 15, color: Colors.black87, height: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para crear las tarjetitas de datos rápidos
  Widget _buildInfoCard(final IconData icon, final String title, final String value) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(icon, size: 36, color: Colors.amber),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}