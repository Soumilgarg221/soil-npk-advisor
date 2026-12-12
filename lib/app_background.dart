import 'package:flutter/material.dart';

const kDarkGreen = Color(0xFF0B2A14);
const kGreen = Color(0xFF2E7D32);
const kLime = Color(0xFFA5D66B);

/// Background image + dark green overlay. Wrap every screen with this.
class AppBackground extends StatelessWidget {
  final Widget child;
  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) => Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/bg.png', fit: BoxFit.cover),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  kDarkGreen.withOpacity(0.88),
                  const Color(0xFF123D1C).withOpacity(0.93),
                ],
              ),
            ),
          ),
          child,
        ],
      );
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  const GlassCard({super.key, required this.child, this.padding = const EdgeInsets.all(18)});

  @override
  Widget build(BuildContext context) => Container(
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.07),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.white.withOpacity(0.12)),
        ),
        child: child,
      );
}