import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../models/sound_item.dart';

class SoundButton extends StatefulWidget {
  final SoundItem sound;
  final VoidCallback onPressed;
  final bool isPlaying;
  final int index;

  const SoundButton({
    super.key,
    required this.sound,
    required this.onPressed,
    this.isPlaying = false,
    required this.index,
  });

  @override
  State<SoundButton> createState() => _SoundButtonState();
}

class _SoundButtonState extends State<SoundButton>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _rippleController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rippleAnimation;
  bool _showAnimation = false;

  @override
  void initState() {
    super.initState();

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _rippleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );

    _rippleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _rippleController, curve: Curves.easeOut),
    );

    // Staggered entrance animation
    Future.delayed(Duration(milliseconds: 100 * widget.index), () {
      if (mounted) {
        _scaleController.forward().then((_) => _scaleController.reverse());
      }
    });
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _rippleController.dispose();
    super.dispose();
  }

  void _handleTap() {
    _scaleController.forward().then((_) => _scaleController.reverse());
    _rippleController.forward().then((_) => _rippleController.reset());

    setState(() => _showAnimation = true);
    widget.onPressed();

    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _showAnimation = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTap: widget.isPlaying ? null : _handleTap,
        child: AnimatedBuilder(
          animation: _rippleAnimation,
          builder: (context, child) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: widget.sound.color
                        .withOpacity(0.3 * _rippleAnimation.value),
                    blurRadius: 20 + (20 * _rippleAnimation.value),
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: widget.sound.gradient ??
                        LinearGradient(
                          colors: [
                            widget.sound.color,
                            widget.sound.color.withOpacity(0.8),
                          ],
                        ),
                  ),
                  child: Stack(
                    children: [
                      // Animated gradient overlay
                      AnimatedBuilder(
                        animation: _rippleAnimation,
                        builder: (context, child) {
                          return Container(
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: Alignment.center,
                                radius: 1.5 * _rippleAnimation.value,
                                colors: [
                                  Colors.white.withOpacity(
                                      0.3 * (1 - _rippleAnimation.value)),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                      // Content
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Icon with glow effect
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.3),
                                    blurRadius: 15,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: Icon(
                                widget.sound.icon,
                                size: 36,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(height: 12),

                            // Sound name
                            Text(
                              widget.sound.name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: -0.3,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),

                            const SizedBox(height: 4),

                            // Subtitle
                            Text(
                              'Tap to play',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.white.withOpacity(0.8),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Lottie animation overlay
                      if (_showAnimation)
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Center(
                              child: SizedBox(
                                width: 100,
                                height: 100,
                                child: Lottie.asset(
                                  'assets/animations/Sound Bars Animation.json',
                                  repeat: true,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.graphic_eq_rounded,
                                      color: Colors.white,
                                      size: 50,
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),

                      // Loading indicator
                      if (widget.isPlaying)
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
