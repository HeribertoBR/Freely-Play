
class ResolvedAudioSource {
  const ResolvedAudioSource({
    required this.uri,
    this.headers = const {},
    this.mimeType,
  });

  final Uri uri;
  final Map<String, String> headers;
  final String? mimeType;
}
