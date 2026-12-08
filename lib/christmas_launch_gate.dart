import 'dart:async';

import 'package:flutter/material.dart';

const christmasMessage =
    'Calculatrice Cosmique vous souhaite de joyeuses fêtes de fin d’année !';
const christmasAsset = 'assets/brand/christmas_cosmic.webp';

bool isChristmas(DateTime localDate) => localDate.month == 12;

/// A session-only greeting: no preference or calculator data is written.
class ChristmasLaunchGate extends StatefulWidget {
  const ChristmasLaunchGate({
    super.key,
    required this.child,
    this.now,
    this.enabled = true,
    this.preview = const bool.fromEnvironment('CHRISTMAS_PREVIEW'),
  });

  final Widget child;
  final DateTime Function()? now;
  final bool enabled;
  final bool preview;

  @override
  State<ChristmasLaunchGate> createState() => _ChristmasLaunchGateState();
}

class _ChristmasLaunchGateState extends State<ChristmasLaunchGate>
    with WidgetsBindingObserver {
  Timer? _timer;
  bool _closed = false;
  bool _active = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
  }

  void _refresh() {
    _timer?.cancel();
    final date = (widget.now ?? DateTime.now)().toLocal();
    _active = widget.enabled && (widget.preview || isChristmas(date));
    if (!widget.enabled || _closed || widget.preview) return;
    final midnight = DateTime(date.year, date.month, date.day + 1);
    _timer = Timer(midnight.difference(date), () {
      if (mounted) setState(_refresh);
    });
  }

  @override
  void didUpdateWidget(covariant ChristmasLaunchGate oldWidget) {
    super.didUpdateWidget(oldWidget);
    _refresh();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) setState(_refresh);
    if (state == AppLifecycleState.paused) _timer?.cancel();
  }

  void _close() {
    _timer?.cancel();
    setState(() => _closed = true);
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visible = _active && !_closed;
    return PopScope(
      canPop: !visible,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && visible) _close();
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Keep the calculator state mounted across calendar transitions.
          Offstage(
            offstage: visible,
            child: TickerMode(enabled: !visible, child: widget.child),
          ),
          if (visible)
            Scaffold(
              backgroundColor: const Color(0xFF050818),
              body: Container(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0.35, -0.35),
                    radius: 1.25,
                    colors: [
                      Color(0xFF342044),
                      Color(0xFF10162D),
                      Color(0xFF050818),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          tooltip: 'Fermer',
                          onPressed: _close,
                          icon: const Icon(Icons.close),
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 560),
                              child: Column(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(24),
                                    child: Image.asset(
                                      christmasAsset,
                                      fit: BoxFit.contain,
                                      excludeFromSemantics: true,
                                      errorBuilder: (_, error, stack) =>
                                          const Icon(
                                            Icons.auto_awesome,
                                            size: 96,
                                            color: Color(0xFFFFE6BC),
                                          ),
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 20),
                                    child: Text(
                                      christmasMessage,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Color(0xFFFFE6BC),
                                        fontSize: 22,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: FilledButton(
                          onPressed: _close,
                          child: const Text('Continuer'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
