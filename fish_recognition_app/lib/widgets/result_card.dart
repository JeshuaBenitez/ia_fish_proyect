import 'package:flutter/material.dart';
import '../models/prediction_result.dart';
import '../data/fish_info.dart'; // 👈 importa el mapa

class ResultCard extends StatelessWidget {
  final PredictionResult result;

  const ResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final speciesLabel = result.prediction;
    final confidencePercent = (result.confidence * 100).toStringAsFixed(1);

    // Buscar info del pez según la etiqueta que viene del modelo
    final info = speciesLabel != null ? fishInfoMap[speciesLabel] : null;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Resultado',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            if (speciesLabel == null || speciesLabel == 'null')
              Text(
                result.message ??
                    'No se reconoce claramente la especie del pez.',
                style: theme.textTheme.bodyMedium,
              )
            else ...[
              // Línea principal con la especie que devuelve el modelo
              Text(
                'Etiqueta del modelo: $speciesLabel',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 4),

              if (info != null) ...[
                Text(
                  '${info.nameEn} / ${info.nameEs}',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Nombre científico: ${info.scientificName}',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
              ] else
                Text(
                  'Información detallada no disponible para esta etiqueta.',
                  style: theme.textTheme.bodyMedium,
                ),

              Text(
                'Confianza del modelo: $confidencePercent %',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),

              if (info != null)
                Text(
                  info.description,
                  style: theme.textTheme.bodyMedium,
                ),
            ],
          ],
        ),
      ),
    );
  }
}
