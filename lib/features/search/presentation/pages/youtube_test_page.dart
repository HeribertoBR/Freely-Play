
import 'package:material_ui/material_ui.dart';
import '../../../player/data/datasources/youtube_music_platform_datasource.dart';

class YouTubeTestPage extends StatefulWidget {
  const YouTubeTestPage({super.key});

  @override
  State<YouTubeTestPage> createState() => _YouTubeTestPageState();
}

class _YouTubeTestPageState extends State<YouTubeTestPage> {
  final TextEditingController _videoIdController =
      TextEditingController();

  final YouTubeMusicPlatformDatasource _datasource =
      YouTubeMusicPlatformDatasource();

  bool _isLoading = false;
  Map<String, dynamic>? _result;
  String? _error;

  @override
  void dispose() {
    _videoIdController.dispose();
    super.dispose();
  }

  Future<void> _resolveAudio() async {
    final videoId = _videoIdController.text.trim();

    if (videoId.isEmpty) {
      setState(() {
        _error = 'Introduce un ID de video de YouTube.';
        _result = null;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
      _result = null;
    });

    try {
      final result = await _datasource.resolveAudio(videoId);

      if (!mounted) return;

      setState(() {
        _result = result;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _error = error.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Widget _buildResult() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_error != null) {
      return _buildStatus(
        icon: Icons.error_outline,
        color: Colors.red,
        title: 'Error de extracción',
        message: _error!,
      );
    }

    if (_result != null) {
      final mimeType = _result!['mimeType'];
      final headers = _result!['headers'];
      final url = _result!['url'];

      return _buildStatus(
        icon: Icons.check_circle_outline,
        color: Colors.green,
        title: 'Audio resuelto correctamente',
        message: [
          'URL válida: ${url is String && url.isNotEmpty ? "Sí" : "No"}',
          'Tipo MIME: ${mimeType ?? "No especificado"}',
          'Encabezados: ${headers is Map ? headers.length : 0}',
          'Transporte por rangos: ${_result!['requireBoundedRange'] == true || _result!['useRangeChunks'] == true ? "Requerido" : "No requerido"}',
        ].join('\n'),
      );
    }

    return _buildStatus(
      icon: Icons.info_outline,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
      title: 'Sin pruebas',
      message: 'Introduce un ID de YouTube para comenzar.',
    );
  }

  Widget _buildStatus({
    required IconData icon,
    required Color color,
    required String title,
    required String message,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SelectableText(
            message,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prueba de YouTube Music'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Extractor de audio',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Prueba la comunicación con InnerTubeX y '
                'comprueba si puede resolver un stream de audio.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _videoIdController,
                enabled: !_isLoading,
                decoration: const InputDecoration(
                  labelText: 'ID del video',
                  hintText: 'Ej. dQw4w9WgXcQ',
                  prefixIcon: Icon(Icons.video_library_outlined),
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.go,
                onSubmitted: (_) => _resolveAudio(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _isLoading ? null : _resolveAudio,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Resolver audio'),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Resultado',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              _buildResult(),
            ],
          ),
        ),
      ),
    );
  }
}
