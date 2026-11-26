extension StringCasing on String {
  /// Capitalize only the first letter of the sentence.
  String get capitalizeFirst {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  /// Capitalize the first letter of each word.
  String get capitalizeWords {
    if (isEmpty) return this;

    return split(' ')
        .map((word) => word.isEmpty
            ? word
            : word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }
}