import 'dart:async';
import 'package:flutter/material.dart';

class MovemberLaunchGate extends StatefulWidget {
  const MovemberLaunchGate({super.key, required this.child, this.now, this.enabled = true});
  final Widget child;
  final DateTime? now;
  final bool enabled;
  @override State<MovemberLaunchGate> createState() => _MovemberLaunchGateState();
}

class _MovemberLaunchGateState extends State<MovemberLaunchGate> {
  Timer? _timer;
  bool _closed = false;
  @override void initState() { super.initState(); if (widget.enabled) _timer = Timer(const Duration(seconds: 10), _close); }
  void _close() { _timer?.cancel(); if (mounted) setState(() => _closed = true); }
  @override void dispose() { _timer?.cancel(); super.dispose(); }
  @override Widget build(BuildContext context) {
    final date = widget.now ?? DateTime.now();
    if (_closed || !widget.enabled || date.year != 2026 || date.month != 11) return widget.child;
    return Scaffold(backgroundColor: const Color(0xff10172f), body: SafeArea(child: Column(children: [
      Expanded(child: Image.asset('assets/brand/movember_2026.png', width: double.infinity, fit: BoxFit.contain, semanticLabel: 'Planète cosmique Movember avec moustache et ruban bleu')),
      Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        const Text('🪐🥸 En novembre, même l’espace parle de santé masculine. Prenons soin de nous et de nos proches. 💙', textAlign: TextAlign.center, style: TextStyle(color: Colors.white)),
        const SizedBox(height: 12), FilledButton(onPressed: _close, child: const Text('Continuer')),
      ])),
    ])));
  }
}
