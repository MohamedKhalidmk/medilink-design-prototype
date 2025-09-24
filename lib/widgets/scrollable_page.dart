import 'package:flutter/material.dart';

class ScrollablePage extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final ScrollController? scrollController;
  final EdgeInsets padding;
  final bool enableOverscroll;

  const ScrollablePage({
    super.key,
    required this.child,
    this.backgroundColor,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.scrollController,
    this.padding = const EdgeInsets.all(16),
    this.enableOverscroll = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor ?? Colors.white,
      appBar: appBar,
      body: CustomScrollView(
        controller: scrollController,
        physics:
            enableOverscroll
                ? const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                )
                : const ClampingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: padding,
            sliver: SliverToBoxAdapter(
              child: Column(
                children: [
                  child,
                  if (enableOverscroll) const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
    );
  }
}

// Animation wrapper for child widgets
class AnimatedEntryWidget extends StatelessWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset? slideOffset;
  final bool enableScale;
  final Curve curve;

  const AnimatedEntryWidget({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 600),
    this.slideOffset,
    this.enableScale = false,
    this.curve = Curves.easeOutCubic,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      duration: duration,
      curve: curve,
      tween: Tween<double>(begin: 0.0, end: 1.0),
      builder: (context, double value, child) {
        return Transform.translate(
          offset:
              slideOffset != null
                  ? Offset(
                    slideOffset!.dx * (1 - value),
                    slideOffset!.dy * (1 - value),
                  )
                  : Offset.zero,
          child: Opacity(
            opacity: value,
            child: Transform.scale(
              scale: enableScale ? 0.5 + (value * 0.5) : 1.0,
              child: child,
            ),
          ),
        );
      },
      child: child,
    );
  }
}
