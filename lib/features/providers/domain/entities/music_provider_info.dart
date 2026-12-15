class MusicProviderInfo {
  const MusicProviderInfo({
    required this.id,
    required this.name,
    required this.description,
    required this.isAvailable,
  });

  final String id;
  final String name;
  final String description;
  final bool isAvailable;
}