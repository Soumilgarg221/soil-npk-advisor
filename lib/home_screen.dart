import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'app_background.dart';
import 'crop_data.dart';
import 'l10n.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _n = TextEditingController();
  final _p = TextEditingController();
  final _k = TextEditingController();
  XFile? _photo;

  Future<void> _takePhoto() async {
    final XFile? img;
    try {
      img = await ImagePicker().pickImage(source: ImageSource.camera, imageQuality: 80);
    } catch (_) {
      // No camera (e.g. simulator) or permission denied.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr(context, 'cameraError'))));
      }
      return;
    }
    if (img == null || !mounted) return;
    setState(() => _photo = img);
    // TODO: run your NPK detection model on File(img.path) and fill _n, _p, _k here.
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr(context, 'photoCaptured'))));
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final soil = Npk(double.parse(_n.text), double.parse(_p.text), double.parse(_k.text));
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, __, ___) => ResultScreen(soil: soil),
        transitionsBuilder: (_, a, __, child) => FadeTransition(
          opacity: a,
          child: SlideTransition(
            position: Tween(begin: const Offset(0, 0.06), end: Offset.zero)
                .animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
            child: child,
          ),
        ),
      ),
    );
  }

  Widget _numField(TextEditingController c, String label, IconData icon) => Padding(
        padding: const EdgeInsets.only(top: 12),
        child: TextFormField(
          controller: c,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: '$label ($kUnit)',
            prefixIcon: Icon(icon, color: kLime),
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.06),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: kLime, width: 1.4),
            ),
          ),
          validator: (v) => (v == null || double.tryParse(v) == null) ? tr(context, 'enterNumber') : null,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: OutlinedButton.icon(
                    onPressed: () => showLanguagePicker(context),
                    icon: const Icon(Icons.translate_rounded, size: 18, color: kLime),
                    label: Text(appLanguages.firstWhere((l) => l.code == langOf(context)).native),
                  ),
                ),
                const SizedBox(height: 4),
                Text(tr(context, 'appTitle'),
                    style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 4),
                Text(tr(context, 'subtitle'), style: TextStyle(color: Colors.white.withValues(alpha: 0.7))),
                const SizedBox(height: 22),
                GlassCard(
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          width: 78,
                          height: 78,
                          color: Colors.white.withValues(alpha: 0.08),
                          child: _photo == null
                              ? const Icon(Icons.landscape_rounded, size: 36, color: kLime)
                              : Image.file(File(_photo!.path), fit: BoxFit.cover),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(tr(context, 'soilPhoto'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                            const SizedBox(height: 8),
                            FilledButton.icon(
                              onPressed: _takePhoto,
                              style: FilledButton.styleFrom(backgroundColor: kGreen),
                              icon: const Icon(Icons.photo_camera_rounded, size: 18),
                              label: Text(tr(context, _photo == null ? 'takePhoto' : 'retake')),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tr(context, 'npkValues'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                      _numField(_n, tr(context, 'nitrogen'), Icons.eco_rounded),
                      _numField(_p, tr(context, 'phosphorus'), Icons.bubble_chart_rounded),
                      _numField(_k, tr(context, 'potassium'), Icons.bolt_rounded),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  height: 56,
                  child: FilledButton(
                    onPressed: _submit,
                    style: FilledButton.styleFrom(
                      backgroundColor: kLime,
                      foregroundColor: kDarkGreen,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Text(tr(context, 'findCrop'),
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}