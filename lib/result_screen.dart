import 'package:flutter/material.dart';
import 'app_background.dart';
import 'crop_data.dart';
import 'l10n.dart';

String _f(double v) => v.toStringAsFixed(v % 1 == 0 ? 0 : 1);

class ResultScreen extends StatelessWidget {
  final Npk soil;
  const ResultScreen({super.key, required this.soil});

  @override
  Widget build(BuildContext context) {
    final matches = recommendCrops(soil).take(5).toList();
    return AppBackground(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(tr(context, 'resultsTitle')),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            GlassCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _SoilStat('N', soil.n),
                  _SoilStat('P', soil.p),
                  _SoilStat('K', soil.k),
                ],
              ),
            ),
            const SizedBox(height: 16),
            for (var i = 0; i < matches.length; i++)
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: Duration(milliseconds: 450 + i * 150),
                curve: Curves.easeOutCubic,
                builder: (_, v, child) => Opacity(
                  opacity: v,
                  child: Transform.translate(offset: Offset(0, 24 * (1 - v)), child: child),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _CropCard(m: matches[i], soil: soil, rank: i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SoilStat extends StatelessWidget {
  final String label;
  final double value;
  const _SoilStat(this.label, this.value);

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.7))),
          const SizedBox(height: 4),
          Text(_f(value), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: kLime)),
        ],
      );
}

class _CropCard extends StatelessWidget {
  final CropMatch m;
  final Npk soil;
  final int rank;
  const _CropCard({required this.m, required this.soil, required this.rank});

  @override
  Widget build(BuildContext context) {
    final pct = (m.score * 100).round();
    final isBest = rank == 0;
    final lang = langOf(context);
    // Secondary line: English name (when another language is selected) and the variety, if there are several.
    final details = [
      if (lang != 'en') m.crop.name('en'),
      if (m.crop.types.length > 1) varietyName(m.type, lang),
    ].join(' • ');
    return Container(
      decoration: isBest
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: kLime, width: 1.5),
            )
          : null,
      child: GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(m.crop.emoji, style: const TextStyle(fontSize: 38)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isBest)
                        Text(tr(context, 'bestMatch'),
                            style: const TextStyle(color: kLime, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
                      Text(m.crop.name(lang), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                      if (details.isNotEmpty)
                        Text(details, style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13)),
                    ],
                  ),
                ),
                Text('$pct%', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: kLime)),
              ],
            ),
            const SizedBox(height: 14),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: m.score),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (_, v, __) => ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: v,
                  minHeight: 8,
                  color: kLime,
                  backgroundColor: Colors.white.withValues(alpha: 0.1),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _NutChip('N', m.rec.n, soil.n, const Color(0xFF81C784)),
                const SizedBox(width: 8),
                _NutChip('P', m.rec.p, soil.p, const Color(0xFFFFB74D)),
                const SizedBox(width: 8),
                _NutChip('K', m.rec.k, soil.k, const Color(0xFF64B5F6)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NutChip extends StatelessWidget {
  final String label;
  final double rec, soil;
  final Color color;
  const _NutChip(this.label, this.rec, this.soil, this.color);

  @override
  Widget build(BuildContext context) {
    final need = rec > soil ? rec - soil : 0.0;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(tr(context, 'needs', {'n': label, 'v': _f(rec)}), style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
            const SizedBox(height: 2),
            Text(need > 0 ? tr(context, 'add', {'v': _f(need)}) : tr(context, 'ok'),
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}