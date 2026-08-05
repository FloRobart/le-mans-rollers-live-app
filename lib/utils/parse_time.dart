/// Parses a time string in the format "HH:MM:SS" or "MM:SS" or "SS" and returns a Duration object.
Duration parseTime(String timeStr) {
  int h = 0, m = 0;
  double s = 0.0;
  List<String> parts = timeStr.split(':');
  if (parts.length == 3) {
    h = int.tryParse(parts[0]) ?? 0;
    m = int.tryParse(parts[1]) ?? 0;
    s = double.tryParse(parts[2]) ?? 0.0;
  } else if (parts.length == 2) {
    m = int.tryParse(parts[0]) ?? 0;
    s = double.tryParse(parts[1]) ?? 0.0;
  } else if (parts.length == 1) {
    s = double.tryParse(parts[0]) ?? 0.0;
  }
  return Duration(hours: h, minutes: m, milliseconds: (s * 1000).round());
}
