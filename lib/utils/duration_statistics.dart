/// Computes the median of a list of durations, null when the list is empty.
Duration? medianDuration(List<Duration> durations) {
  if (durations.isEmpty) {
    return null;
  }

  final sortedDurations = [...durations]..sort();
  final middleIndex = sortedDurations.length ~/ 2;

  if (sortedDurations.length.isOdd) {
    return sortedDurations[middleIndex];
  }

  return (sortedDurations[middleIndex - 1] + sortedDurations[middleIndex]) ~/ 2;
}

/// Computes the mean of a list of durations, null when the list is empty.
Duration? meanDuration(List<Duration> durations) {
  if (durations.isEmpty) {
    return null;
  }

  final total = durations.fold(
    Duration.zero,
    (sum, duration) => sum + duration,
  );

  return total ~/ durations.length;
}
