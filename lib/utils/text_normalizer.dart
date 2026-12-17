/// Accented characters found in the team names of European events, with their plain equivalent.
const Map<String, String> _plainCharacters = {
  'à': 'a',
  'á': 'a',
  'â': 'a',
  'ã': 'a',
  'ä': 'a',
  'å': 'a',
  'ç': 'c',
  'è': 'e',
  'é': 'e',
  'ê': 'e',
  'ë': 'e',
  'ì': 'i',
  'í': 'i',
  'î': 'i',
  'ï': 'i',
  'ñ': 'n',
  'ò': 'o',
  'ó': 'o',
  'ô': 'o',
  'õ': 'o',
  'ö': 'o',
  'ø': 'o',
  'ù': 'u',
  'ú': 'u',
  'û': 'u',
  'ü': 'u',
  'ý': 'y',
  'ÿ': 'y',
  'æ': 'ae',
  'œ': 'oe',
  'ß': 'ss',
};

/// Normalizes a text so that comparisons ignore case, accents and surrounding spaces.
String normalizeText(String value) {
  final lowerCased = value.trim().toLowerCase();
  final buffer = StringBuffer();

  for (final character in lowerCased.split('')) {
    buffer.write(_plainCharacters[character] ?? character);
  }

  return buffer.toString();
}
