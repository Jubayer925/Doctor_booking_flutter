
import 'package:flutter/material.dart';

class EqualizerLoading extends StatefulWidget {
  const EqualizerLoading({super.key, this.barColor = Colors.white});

  final Color barColor;

  @override
  State<EqualizerLoading> createState() => _EqualizerLoadingState();
}

class _EqualizerLoadingState extends State<EqualizerLoading>
    with TickerProviderStateMixin {
  late final List<AnimationController> controllers;
  late final List<Animation<double>> animations;

  @override
  void initState() {
    super.initState();

    controllers = List.generate(3, (i) {
      return AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 600),
      )..repeat(reverse: true, period: Duration(milliseconds: 400 + (i * 150)));
    });

    animations = controllers.map((c) {
      return Tween<double>(begin: 10, end: 30).animate(
        CurvedAnimation(parent: c, curve: Curves.easeInOut),
      );
    }).toList();
  }

  @override
  void dispose() {
    for (final c in controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 50,
      height: 40,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(3, (i) {
          return AnimatedBuilder(
            animation: animations[i],
            builder: (context, child) {
              return Container(
                width: 6,
                height: animations[i].value,
                decoration: BoxDecoration(
                  color: widget.barColor,
                  borderRadius: BorderRadius.circular(3),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
