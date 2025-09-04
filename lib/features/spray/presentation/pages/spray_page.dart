import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import '../../../../shared/widgets/breeze_button.dart';
import '../../../../shared/widgets/breeze_background.dart';
import '../../../../shared/widgets/breeze_app_bar.dart';
import '../../../../shared/widgets/custom_svg_icon.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../widgets/receive_tab.dart';

// Particle class for the spray animation
class Particle {
  double x;
  double y;
  double velocityX;
  double velocityY;
  double life;
  double size;

  Particle({
    required this.x,
    required this.y,
    required this.velocityX,
    required this.velocityY,
    required this.life,
    required this.size,
  });

  void update() {
    x += velocityX;
    y += velocityY;
    life -= 0.02; // Decay rate
    velocityY += 0.1; // Gravity effect
  }
}

class SprayPage extends StatefulWidget {
  const SprayPage({super.key});

  @override
  State<SprayPage> createState() => _SprayPageState();
}

class _SprayPageState extends State<SprayPage> with TickerProviderStateMixin {
  bool _isSpraySelected = true;
  final double _sprayBalance = 10.0; // Set to 0.0 to test empty state
  bool _isSprayingActive = false;
  bool _isContinuousSpraying = false;

  // Animation controllers
  late AnimationController _sprayerScaleController;
  late AnimationController _particleController;
  late AnimationController _breezeController;

  // Animations
  late Animation<double> _sprayerScale;
  late Animation<double> _breezeOffset;

  // Particle system
  List<Particle> _particles = [];
  final int _maxParticles = 15;
  // Key for the spray area so we can convert global -> local
  final GlobalKey _sprayAreaKey = GlobalKey();

  // Throttling for pan updates
  DateTime _lastPanUpdate = DateTime.now();
  static const Duration _panThrottle = Duration(milliseconds: 100);

  // Example address for Receive tab
  final String _walletAddress = 'Hsuyi5cyNM4Wx3CU9jDdjFeZLi2q6QUEUfKNARWsKhrX';

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    // Sprayer scale animation (breathing effect)
    _sprayerScaleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _sprayerScale = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _sprayerScaleController, curve: Curves.easeInOut),
    );

    // Particle system controller
    _particleController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Breeze (money) animation controller
    _breezeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _breezeOffset = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _breezeController, curve: Curves.easeOut),
    );

    // Add listeners for continuous animation during spraying
    _sprayerScaleController.addStatusListener((status) {
      if (_isSprayingActive && status == AnimationStatus.completed) {
        _sprayerScaleController.reverse();
      } else if (_isSprayingActive && status == AnimationStatus.dismissed) {
        _sprayerScaleController.forward();
      }
    });
  }

  @override
  void dispose() {
    _sprayerScaleController.dispose();
    _particleController.dispose();
    _breezeController.dispose();
    super.dispose();
  }

  void _startSpraying() {
    if (_sprayBalance <= 0) return;

    setState(() {
      _isSprayingActive = true;
      _isContinuousSpraying = true;
    });

    // Haptic feedback for button press
    HapticFeedback.mediumImpact();

    // Start animations - include breeze animation for automatic spray
    _sprayerScaleController.repeat(reverse: true);
    _particleController.repeat();
    _breezeController.repeat(); // Show breeze during automatic spray

    // Generate particles continuously
    _generateParticles();
  }

  void _stopContinuousSpraying() {
    setState(() {
      _isSprayingActive = false;
      _isContinuousSpraying = false;
    });

    _sprayerScaleController.stop();
    _sprayerScaleController.reset();
    _particleController.stop();
    _breezeController.stop();

    setState(() => _particles.clear());
  }

  void _toggleContinuousSpray() {
    if (_isContinuousSpraying) {
      _stopContinuousSpraying();
    } else {
      _startSpraying();
    }
  }

  // One-shot burst for taps (with sound and haptic)
  void _burstAt(Offset localPos, {bool withFeedback = true}) {
    if (_sprayBalance <= 0) return;

    // Play sound and haptic only for discrete taps, not continuous pan
    if (withFeedback) {
      // Use a more pleasant spray-like sound
      HapticFeedback.mediumImpact();
    }

    // Use consistent mouth position
    final mouthPos = _getMouthPosition();

    final random = math.Random();
    setState(() {
      for (int i = 0; i < 4; i++) {
        if (_particles.length < _maxParticles) {
          _particles.add(
            Particle(
              x: mouthPos.dx + (random.nextDouble() * 12 - 6),
              y: mouthPos.dy + (random.nextDouble() * 8 - 4),
              velocityX: random.nextDouble() * 4 - 2,
              velocityY: -(random.nextDouble() * 2 + 0.5),
              life: 1.0,
              size: random.nextDouble() * 6 + 3,
            ),
          );
        }
      }
    });

    // Trigger breeze animation only once per tap/gesture start
    if (withFeedback) {
      _breezeController.forward(from: 0.0);
    }
  }

  void _generateParticles() {
    if (!_isSprayingActive) return;

    final random = math.Random();
    final mouthPos = _getMouthPosition();

    setState(() {
      // Add new particles
      for (int i = 0; i < 3; i++) {
        if (_particles.length < _maxParticles) {
          _particles.add(
            Particle(
              x: mouthPos.dx + random.nextDouble() * 24 - 12,
              y: mouthPos.dy + random.nextDouble() * 12 - 6,
              velocityX: random.nextDouble() * 4 - 2,
              velocityY: -(random.nextDouble() * 2 + 0.5),
              life: 1.0,
              size: random.nextDouble() * 8 + 4,
            ),
          );
        }
      }

      // Update existing particles
      _particles = _particles.where((particle) {
        particle.update();
        return particle.life > 0;
      }).toList();
    });

    // Continue generating particles while spraying
    if (_isSprayingActive) {
      Future.delayed(const Duration(milliseconds: 50), () {
        _generateParticles();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BreezeBackground(
      includeTopSafeArea: false,
      dotSize: 3,
      dotOpacity: 0.5,
      showDotTexture: true,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: BreezeAppBar(
          showCopyIcon: true,
          showSearchIcon: false,
          showTabs: true,
          selectedTab: _isSpraySelected ? 'spray' : 'receive',
          onSprayTabTap: () => setState(() => _isSpraySelected = true),
          onReceiveTabTap: () => setState(() => _isSpraySelected = false),
        ),

        body: GestureDetector(
          key: _sprayAreaKey,
          behavior: HitTestBehavior.opaque,
          onPanStart: (details) {
            // Start manual spray mode - no sound/haptic yet, just breathing animation
            if (_sprayBalance <= 0) return;
            setState(() => _isSprayingActive = true);
            _sprayerScaleController.repeat(reverse: true);

            // First burst with feedback (sound/haptic/breeze once)
            final local = _getLocalPosition(details.localPosition);
            _burstAt(local, withFeedback: true);
          },
          onPanUpdate: (details) {
            if (_sprayBalance <= 0) return;

            // Throttle pan updates to prevent excessive particles and lag
            final now = DateTime.now();
            if (now.difference(_lastPanUpdate) < _panThrottle) return;
            _lastPanUpdate = now;

            // Continuous spray during pan - no sound/haptic, just particles
            final local = _getLocalPosition(details.localPosition);
            _burstAt(local, withFeedback: false);
          },
          onPanEnd: (details) {
            // Stop manual spray breathing effect
            setState(() => _isSprayingActive = false);
            _sprayerScaleController.stop();
            _sprayerScaleController.reset();
          },
          onTapDown: (details) {
            // Single tap - one burst with full feedback
            if (_isContinuousSpraying) return; // ignore while continuous
            if (_sprayBalance <= 0) return;
            final local = _getLocalPosition(details.localPosition);
            _burstAt(local, withFeedback: true);
          },
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Tab content area (Spray or Receive)
              Expanded(
                child: _isSpraySelected
                    ? Stack(
                        children: [
                          // Balance display
                          Positioned(
                            left: 0,
                            right: 0,
                            child: _buildBalanceSection(),
                          ),
                          Center(child: _buildSprayGunIllustration()),
                          // Particle overlay
                          CustomPaint(
                            painter: ParticlePainter(_particles),
                            size: Size.infinite,
                          ),
                        ],
                      )
                    : ReceiveTab(address: _walletAddress),
              ),

              // Bottom spray button (show if balance > 0 and on Spray tab)
              if (_isSpraySelected && _sprayBalance > 0) ...[
                const SizedBox(height: 24),
                _buildSprayButton(),
              ],

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceSection() {
    return Column(
      children: [
        Text(
          'Spray Balance',
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.secondaryText,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          '\$${_sprayBalance.toInt()}',
          style: AppTypography.balance.copyWith(
            fontWeight: FontWeight.w900,
            fontSize: 48,
            height: 1.0,
            color: AppColors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildSprayGunIllustration() {
    final bool hasBalance = _sprayBalance > 0;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Use local coordinates within this widget for breeze SVGs
        final localMouthOffset = Offset(
          constraints.maxWidth / 2 + 20,
          (400 / 2) - 80,
        );

        return AnimatedBuilder(
          animation: _sprayerScaleController,
          builder: (context, child) {
            return Transform.scale(
              scale: _isSprayingActive ? _sprayerScale.value : 1.0,
              child: SizedBox(
                width: double.infinity,
                height: 400,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Main sprayer SVG
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 110,
                      child: CustomSvgIcon(
                        assetPath: hasBalance
                            ? 'assets/images/svgs/sprayer.svg'
                            : 'assets/images/svgs/blank.svg',
                        width: 250,
                        height: 250,
                      ),
                    ),

                    // Breeze (money) particles coming out during any spray mode
                    if (_isSprayingActive && hasBalance) ...[
                      for (int i = 0; i < 3; i++)
                        AnimatedBuilder(
                          animation: _breezeController,
                          builder: (context, child) {
                            final offset = _breezeOffset.value * (i + 1) * 50;
                            return Positioned(
                              left: localMouthOffset.dx + offset + (i * 12),
                              top: localMouthOffset.dy - offset + (i * 6),
                              child: Opacity(
                                opacity: math.max(0, 1 - _breezeOffset.value),
                                child: CustomSvgIcon(
                                  assetPath: 'assets/images/svgs/breeze.svg',
                                  width: 30 + (i * 5),
                                  height: 30 + (i * 5),
                                ),
                              ),
                            );
                          },
                        ),
                    ],
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSprayButton() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.4,
      child: BreezeButton(
        text: _isContinuousSpraying ? 'Stop' : 'Spray',
        onPressed: _toggleContinuousSpray,
        variant: _isContinuousSpraying
            ? ButtonVariant.secondary
            : ButtonVariant.primary,
        fullWidth: true,
        size: ButtonSize.round,
      ),
    );
  }

  // Helper to get consistent mouth position for both particles and breeze SVGs
  Offset _getMouthPosition() {
    final screen = MediaQuery.of(context).size;
    final topPadding = 16 + MediaQuery.of(context).viewPadding.top + 24;

    // Mouth position in global screen coordinates
    return Offset(screen.width / 2 + 20, topPadding + (400 / 2) - 80);
  }

  // Helper to convert local position for the spray area. If the incoming local is
  // from the GestureDetector, it's already local; otherwise fall back to center.
  Offset _getLocalPosition(Offset local) {
    // The GestureDetector already provides a local position within the spray area,
    // so just clamp to a reasonable region and return.
    return Offset(
      local.dx.clamp(0.0, MediaQuery.of(context).size.width),
      local.dy.clamp(0.0, MediaQuery.of(context).size.height),
    );
  }
}

// Custom painter for particle effects
class ParticlePainter extends CustomPainter {
  final List<Particle> particles;

  ParticlePainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFC245)
      ..style = PaintingStyle.fill;

    for (final particle in particles) {
      paint.color = const Color(0xFFFFC245).withValues(alpha: particle.life);
      canvas.drawCircle(Offset(particle.x, particle.y), particle.size, paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
