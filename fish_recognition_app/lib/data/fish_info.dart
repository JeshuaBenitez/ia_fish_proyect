// lib/data/fish_info.dart

class FishInfo {
  final String key; // etiqueta tal como viene del modelo
  final String nameEn;
  final String nameEs;
  final String scientificName;
  final String description;

  const FishInfo({
    required this.key,
    required this.nameEn,
    required this.nameEs,
    required this.scientificName,
    required this.description,
  });
}

// Mapa de etiqueta -> información del pez
const Map<String, FishInfo> fishInfoMap = {
  'Big Head Carp': FishInfo(
    key: 'Big Head Carp',
    nameEn: 'Bighead carp',
    nameEs: 'Carpa cabezona',
    scientificName: 'Hypophthalmichthys nobilis',
    description:
        'Carpa de agua dulce originaria de Asia oriental. Tiene una cabeza muy grande y ojos bajos. '
        'Se usa ampliamente en acuicultura y se alimenta de fitoplancton y zooplancton; en varios países '
        'se considera especie invasora.',
  ),
  'CatFish': FishInfo(
    key: 'CatFish',
    nameEn: 'Catfish',
    nameEs: 'Bagre',
    scientificName: 'Orden Siluriformes',
    description:
        'Grupo muy diverso de peces conocidos por sus “bigotes” (barbillones) similares a los de un gato. '
        'La mayoría no tiene escamas y existen cerca de 3,000 especies diferentes en todo el mundo.',
  ),
  'Gold Fish': FishInfo(
    key: 'Gold Fish',
    nameEn: 'Goldfish',
    nameEs: 'Pez dorado (carpín dorado)',
    scientificName: 'Carassius auratus',
    description:
        'Carpa pequeña de agua dulce originaria de China, criada selectivamente por su color desde hace '
        'más de 1,000 años. Es una mascota muy popular, pero puede convertirse en especie invasora si se '
        'libera en lagos o ríos.',
  ),
  'Silver Barb': FishInfo(
    key: 'Silver Barb',
    nameEn: 'Silver barb (Java barb)',
    nameEs: 'Barbo plateado',
    scientificName: 'Barbonymus gonionotus',
    description:
        'Pez de agua dulce usado en acuicultura en el sudeste asiático. Tiene cuerpo plateado y comprimido. '
        'Se ha usado para controlar la vegetación acuática porque se alimenta de plantas submarinas.',
  ),
  'Silver Carp': FishInfo(
    key: 'Silver Carp',
    nameEn: 'Silver carp',
    nameEs: 'Carpa plateada',
    scientificName: 'Hypophthalmichthys molitrix',
    description:
        'Carpa asiática filtradora de plancton, muy usada en acuicultura. En diversos ríos se ha vuelto '
        'una especie invasora, alcanzando grandes densidades y compitiendo con peces nativos por alimento.',
  ),
};
