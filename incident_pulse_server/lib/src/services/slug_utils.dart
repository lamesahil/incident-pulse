/// Utilities for validating and normalizing URL-safe service slugs.
final class SlugUtils {
  const SlugUtils._();

  static final RegExp _nonAlnum = RegExp(r'[^a-z0-9]+');
  static final RegExp _edgeHyphens = RegExp(r'^-+|-+$');

  /// Normalizes a free-text name or slug candidate into lowercase kebab-case.
  static String normalize(String input) {
    final normalized = input
        .trim()
        .toLowerCase()
        .replaceAll(_nonAlnum, '-')
        .replaceAll(_edgeHyphens, '');
    if (normalized.isEmpty) {
      throw ArgumentError.value(input, 'slug', 'Slug cannot be empty.');
    }
    if (normalized.length > 64) {
      return normalized.substring(0, 64).replaceAll(_edgeHyphens, '');
    }
    return normalized;
  }
}
