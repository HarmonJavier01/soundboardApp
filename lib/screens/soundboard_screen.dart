import 'package:flutter/material.dart';
import 'package:soundboard_app/widgets/heaader_section.dart';
import '../widgets/sound_button.dart';
import '../services/audio_service.dart';
import '../models/sound_item.dart';

class SoundboardScreen extends StatefulWidget {
  const SoundboardScreen({super.key});

  @override
  State<SoundboardScreen> createState() => _SoundboardScreenState();
}

class _SoundboardScreenState extends State<SoundboardScreen>
    with SingleTickerProviderStateMixin {
  final AudioService _audioService = AudioService();
  bool _isPlaying = false;
  late AnimationController _headerController;

  final List<SoundItem> sounds = [
    SoundItem(
      id: '1',
      name: 'Bubble Pop',
      icon: Icons.bubble_chart_rounded,
      color: const Color(0xFF4ECDC4),
      gradient: const LinearGradient(
        colors: [Color(0xFF4ECDC4), Color(0xFF44A08D)],
      ),
      assetPath: 'sounds/bubble-pop-406640.mp3',
      url: 'https://www.soundjay.com/buttons/sounds/button-09.mp3',
    ),
    SoundItem(
      id: '2',
      name: 'Applause',
      icon: Icons.celebration_rounded,
      color: const Color(0xFFFF6B6B),
      gradient: const LinearGradient(
        colors: [Color(0xFFFF6B6B), Color(0xFFEE5A6F)],
      ),
      assetPath: 'sounds/applause-383901.mp3',
      url: 'https://pixabay.com/sound-effects/applause-383901/',
    ),
    SoundItem(
      id: '3',
      name: 'Bell FX',
      icon: Icons.notifications_active_rounded,
      color: const Color(0xFFFECA57),
      gradient: const LinearGradient(
        colors: [Color(0xFFFECA57), Color(0xFFFF9F43)],
      ),
      assetPath: 'sounds/bell-fx-410608.mp3',
      url: 'https://www.soundjay.com/misc/sounds/bell-ringing-01.mp3',
    ),
    SoundItem(
      id: '4',
      name: 'Censor Beep',
      icon: Icons.volume_up_rounded,
      color: const Color(0xFF5F27CD),
      gradient: const LinearGradient(
        colors: [Color(0xFF5F27CD), Color(0xFF341F97)],
      ),
      assetPath: 'sounds/censor-beep-1-372459.mp3',
      url: 'https://www.soundjay.com/buttons/sounds/beep-07.mp3',
    ),
    SoundItem(
      id: '5',
      name: 'Horror Hit',
      icon: Icons.music_note_rounded,
      color: const Color(0xFFE74C3C),
      gradient: const LinearGradient(
        colors: [Color(0xFFE74C3C), Color(0xFFC0392B)],
      ),
      assetPath: 'sounds/horror-hit-logo-142395.mp3',
      url: 'https://www.soundjay.com/buttons/sounds/button-16.mp3',
    ),
    SoundItem(
      id: '6',
      name: 'Whoosh',
      icon: Icons.wind_power_rounded,
      color: const Color(0xFF3498DB),
      gradient: const LinearGradient(
        colors: [Color(0xFF3498DB), Color(0xFF2980B9)],
      ),
      assetPath: 'sounds/long-whoosh-194554.mp3',
      url: 'https://pixabay.com/sound-effects/long-whoosh-194554/',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _headerController.dispose();
    _audioService.dispose();
    super.dispose();
  }

  Future<void> _playSound(SoundItem sound) async {
    setState(() => _isPlaying = true);

    try {
      if (sound.assetPath != null) {
        await _audioService.playAsset(sound.assetPath!);
      } else if (sound.url != null) {
        await _audioService.playUrl(sound.url!);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isPlaying = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'Pro Soundboard',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () => _showInfoDialog(),
            tooltip: 'About',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    const Color(0xFF1A202C),
                    const Color(0xFF2D3748),
                  ]
                : [
                    const Color(0xFFF8F9FA),
                    const Color(0xFFE9ECEF),
                  ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header Section
              HeaderSection(controller: _headerController),

              const SizedBox(height: 20),

              // Stats Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6C63FF), Color(0xFF5A52D5)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6C63FF).withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem(Icons.music_note_rounded,
                          '${sounds.length}', 'Sounds'),
                      Container(
                        width: 1,
                        height: 40,
                        color: Colors.white.withOpacity(0.3),
                      ),
                      _buildStatItem(
                          Icons.library_music_rounded, 'Pro', 'Quality'),
                      Container(
                        width: 1,
                        height: 40,
                        color: Colors.white.withOpacity(0.3),
                      ),
                      _buildStatItem(Icons.stars_rounded, '5.0', 'Rating'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Sound Grid
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.0,
                    ),
                    itemCount: sounds.length,
                    itemBuilder: (context, index) {
                      return SoundButton(
                        sound: sounds[index],
                        onPressed: () => _playSound(sounds[index]),
                        isPlaying: _isPlaying,
                        index: index,
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _audioService.stopAll(),
        icon: const Icon(Icons.stop_rounded),
        label: const Text('Stop All'),
        backgroundColor: const Color(0xFFFF6B6B),
        elevation: 8,
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  void _showInfoDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6C63FF), Color(0xFF5A52D5)],
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.info_rounded,
                  color: Colors.white,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Pro Soundboard',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Professional soundboard app with:\n\n'
                '✨ Modern UI/UX Design\n'
                '🎵 audioplayers Package\n'
                '🎨 Google Fonts (Inter)\n'
                '🎭 Lottie Animations\n\n'
                'Tap any sound button to play!',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 14,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF6C63FF),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Got it!',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
