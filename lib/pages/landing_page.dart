import 'dart:async';
import 'package:flutter/material.dart';
import 'package:nutrition_app/pages/home_page.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late Timer _timer;

  final List<_SlideData> _slides = [
    _SlideData(
      imagePath: 'lib/images/girl.png',
      bgGradient: [Color(0xFFFCE4EC), Color(0xFFF8BBD9)],
      accentColor: Color(0xFFF472B6),
      title: 'Welcome to NutriKids',
      subtitle:
          'Your personalized companion for tracking your child\'s nutrition and healthy growth.',
      icon: Icons.child_care,
    ),
    _SlideData(
      imagePath: 'lib/images/weight.png',
      bgGradient: [Color(0xFFE3F2FD), Color(0xFFBBDEFB)],
      accentColor: Color(0xFF60A5FA),
      title: 'Track Health Metrics',
      subtitle:
          'Monitor age, weight, height and W/H ratio — all in one glance.',
      icon: Icons.monitor_heart,
    ),
    _SlideData(
      imagePath: 'lib/images/height.png',
      bgGradient: [Color(0xFFF3E5F5), Color(0xFFE1BEE7)],
      accentColor: Color(0xFFA78BFA),
      title: 'Smart Meal Guidance',
      subtitle:
          'Get age-appropriate nutrition tips and meal suggestions tailored just for your child.',
      icon: Icons.restaurant_menu,
    ),
    _SlideData(
      imagePath: 'lib/images/boy.png',
      bgGradient: [Color(0xFFE8F5E9), Color(0xFFC8E6C9)],
      accentColor: Color(0xFF34D399),
      title: 'Personalized for You',
      subtitle:
          'Choose boy or girl themes, switch languages, and make it truly yours.',
      icon: Icons.star_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      final next = (_currentPage + 1) % _slides.length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _goToHome() {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_currentPage];

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: slide.bgGradient,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Skip button
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: TextButton(
                    onPressed: _goToHome,
                    child: Text(
                      'Skip',
                      style: TextStyle(
                        color: slide.accentColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ),

              // Carousel
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  itemCount: _slides.length,
                  itemBuilder: (context, index) {
                    return _SlideWidget(
                      data: _slides[index],
                      isActive: index == _currentPage,
                    );
                  },
                ),
              ),

              // Page indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_slides.length, (i) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: i == _currentPage ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _currentPage
                          ? slide.accentColor
                          : slide.accentColor.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 32),

              // Get Started button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: SizedBox(
                  width: double.infinity,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    decoration: BoxDecoration(
                      color: slide.accentColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: slide.accentColor.withOpacity(0.4),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: _goToHome,
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 18),
                          child: Text(
                            'Get Started',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlideData {
  final String imagePath;
  final List<Color> bgGradient;
  final Color accentColor;
  final String title;
  final String subtitle;
  final IconData icon;

  const _SlideData({
    required this.imagePath,
    required this.bgGradient,
    required this.accentColor,
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class _SlideWidget extends StatelessWidget {
  final _SlideData data;
  final bool isActive;

  const _SlideWidget({required this.data, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration area
          AnimatedScale(
            scale: isActive ? 1.0 : 0.85,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.6),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: data.accentColor.withOpacity(0.2),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    data.icon,
                    size: 80,
                    color: data.accentColor.withOpacity(0.15),
                  ),
                  Image.asset(
                    data.imagePath,
                    width: 130,
                    height: 130,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 44),

          // Title
          AnimatedOpacity(
            opacity: isActive ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 400),
            child: Text(
              data.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: data.accentColor,
                letterSpacing: 0.3,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Subtitle
          AnimatedOpacity(
            opacity: isActive ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 500),
            child: Text(
              data.subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Colors.black.withOpacity(0.55),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
