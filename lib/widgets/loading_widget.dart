import 'package:flutter/material.dart';

// A reusable shimmer effect widget
class Shimmer extends StatefulWidget {
  final Widget child;
  const Shimmer({super.key, required this.child});

  @override
  _ShimmerState createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcATop,
      shaderCallback: (bounds) {
        return LinearGradient(
          colors: const [Color(0xFFE0E0E0), Color(0xFFF5F5F5), Color(0xFFE0E0E0)],
          stops: const [0.1, 0.5, 0.9],
          transform: _SlidingGradientTransform(slidePercent: _controller.value),
        ).createShader(bounds);
      },
      child: widget.child,
    );
  }
}

class _SlidingGradientTransform extends GradientTransform {
  final double slidePercent;
  const _SlidingGradientTransform({required this.slidePercent});

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    // Moves the gradient across the child widget
    return Matrix4.translationValues(bounds.width * slidePercent * 2 - bounds.width, 0.0, 0.0);
  }
}

// A generic shimmer loading list
class LoadingShimmer extends StatelessWidget {
  final int itemCount;
  final Widget shimmerCard;

  const LoadingShimmer({
    super.key,
    this.itemCount = 3,
    required this.shimmerCard,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Shimmer(
          child: shimmerCard,
        );
      },
    );
  }
}

// A placeholder card for announcements
class AnnouncementShimmerCard extends StatelessWidget {
  const AnnouncementShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(width: double.infinity, height: 20.0, color: Colors.white),
            const SizedBox(height: 10),
            Container(width: double.infinity, height: 14.0, color: Colors.white),
            const SizedBox(height: 5),
            Container(width: MediaQuery.of(context).size.width * 0.5, height: 14.0, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

