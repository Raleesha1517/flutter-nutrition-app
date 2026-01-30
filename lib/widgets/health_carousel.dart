import 'dart:async';
import 'package:flutter/material.dart';
import 'package:nutrition_app/generated/app_localizations.dart';

class HealthCarousel extends StatefulWidget {
  final int age;
  final double weight; // kg
  final double height; // cm

  const HealthCarousel({
    super.key,
    required this.age,
    required this.weight,
    required this.height,
  });

  @override
  State<HealthCarousel> createState() => _HealthCarouselState();
}

class _HealthCarouselState extends State<HealthCarousel> {
  final PageController _controller = PageController();
  late Timer _timer;
  int _index = 0;

  double get whRatio => widget.weight / widget.height;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 15), (_) {
      _index = (_index + 1) % 2;
      _controller.animateToPage(
        _index,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: PageView(
        controller: _controller,
        children: [
          _row(
            _card(
              AppLocalizations.of(context)!.age,
              "${widget.age} yrs",
              'lib/images/age.png',
            ),
            _card(
              AppLocalizations.of(context)!.weight,
              "${widget.weight} kg",
              'lib/images/weight.png',
            ),
          ),
          _row(
            _card(
              AppLocalizations.of(context)!.height,
              "${widget.height} cm",
              'lib/images/height.png',
            ),
            _card(
              AppLocalizations.of(context)!.wh,
              whRatio.toStringAsFixed(2),
              'lib/images/wh.png',
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(Widget left, Widget right) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Expanded(child: left),
          const SizedBox(width: 12),
          Expanded(child: right),
        ],
      ),
    );
  }

  Widget _card(String title, String value, String imagePath) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.onPrimary.withOpacity(1),
            Theme.of(context).colorScheme.tertiary.withOpacity(1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Text
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // PNG image instead of icon
          Image.asset(imagePath, width: 80, height: 150, fit: BoxFit.contain),
        ],
      ),
    );
  }
}
