
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../domain/entities/track.dart';

class PlayerPage extends StatefulWidget {
  const PlayerPage({super.key});

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  // Datos temporales para probar la interfaz.
  final Track _track = const Track(
    id: 'demo-001',
    title: 'Midnight City',
    artist: 'M83',
    album: 'Hurry Up, We’re Dreaming',
    duration: Duration(minutes: 4, seconds: 3),
  );

  bool _isPlaying = false;
  bool _isFavorite = false;
  bool _isShuffled = false;
  bool _isRepeating = false;

  double _progress = 0;
  double _volume = 0.8;

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds.remainder(60);

    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_down),
          onPressed: () => context.pop(),
        ),
        title: const Column(
          children: [
            Text(
              'REPRODUCIENDO DESDE',
              style: TextStyle(
                fontSize: 10,
                letterSpacing: 1.2,
                color: AppColors.textSecondary,
              ),
            ),
            Text(
              'Freely Play',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.screenPadding,
          ),
          child: Column(
            children: [
              const SizedBox(height: AppDimensions.space16),

              _buildArtwork(),

              const SizedBox(height: AppDimensions.space32),

              _buildTrackInformation(),

              const SizedBox(height: AppDimensions.space24),

              _buildProgress(),

              const SizedBox(height: AppDimensions.space16),

              _buildPlaybackControls(),

              const SizedBox(height: AppDimensions.space32),

              _buildVolumeControl(),

              const SizedBox(height: AppDimensions.space24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildArtwork() {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF6544A0),
              Color(0xFF176C78),
              Color(0xFF101010),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(
            AppDimensions.radius24,
          ),
        ),
        child: const Icon(
          Icons.graphic_eq,
          size: 110,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildTrackInformation() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _track.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppDimensions.space4),
              Text(
                _track.artist,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppDimensions.space4),
              Text(
                _track.album,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            setState(() {
              _isFavorite = !_isFavorite;
            });
          },
          icon: Icon(
            _isFavorite ? Icons.favorite : Icons.favorite_border,
            color: _isFavorite
                ? AppColors.primary
                : AppColors.textSecondary,
            size: 28,
          ),
        ),
      ],
    );
  }

  Widget _buildProgress() {
    final currentPosition = Duration(
      milliseconds: (_progress * _track.duration.inMilliseconds).round(),
    );

    return Column(
      children: [
        Slider(
          value: _progress,
          min: 0,
          max: 1,
          onChanged: (value) {
            setState(() {
              _progress = value;
            });
          },
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.space4,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatDuration(currentPosition),
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
              Text(
                _formatDuration(_track.duration),
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlaybackControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {
            setState(() {
              _isShuffled = !_isShuffled;
            });
          },
          icon: Icon(
            Icons.shuffle,
            color: _isShuffled
                ? AppColors.secondary
                : AppColors.textSecondary,
          ),
        ),

        IconButton(
          onPressed: () {
            setState(() {
              _progress = 0;
            });
          },
          icon: const Icon(Icons.skip_previous, size: 34),
        ),

        IconButton(
          onPressed: () {
            setState(() {
              _isPlaying = !_isPlaying;
            });
          },
          icon: Icon(
            _isPlaying ? Icons.pause_circle : Icons.play_circle,
            size: 72,
            color: AppColors.primary,
          ),
        ),

        IconButton(
          onPressed: () {
            setState(() {
              _progress = 0;
            });
          },
          icon: const Icon(Icons.skip_next, size: 34),
        ),

        IconButton(
          onPressed: () {
            setState(() {
              _isRepeating = !_isRepeating;
            });
          },
          icon: Icon(
            Icons.repeat,
            color: _isRepeating
                ? AppColors.secondary
                : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildVolumeControl() {
    return Row(
      children: [
        const Icon(
          Icons.volume_down,
          color: AppColors.textSecondary,
          size: 20,
        ),
        Expanded(
          child: Slider(
            value: _volume,
            min: 0,
            max: 1,
            onChanged: (value) {
              setState(() {
                _volume = value;
              });
            },
          ),
        ),
        const Icon(
          Icons.volume_up,
          color: AppColors.textSecondary,
          size: 20,
        ),
      ],
    );
  }
}
