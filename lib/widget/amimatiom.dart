import 'package:flutter/material.dart';

class AnimatedBackground extends StatefulWidget {
  final Widget child; // ✅ هنا نضيف الـ child

  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground> {
  List<List<Color>> gradients = [
    [const Color(0xFF37353E), const Color(0xFF44444E)],
    [const Color.fromARGB(255, 29, 46, 73), const Color(0xFF1976D2)],
    [const Color(0xFF4E342E), const Color(0xFF3E2723)],
  ];

  int index = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), changeGradient);
  }

  void changeGradient() {
    setState(() {
      index = (index + 1) % gradients.length;
    });
    Future.delayed(const Duration(seconds: 5), changeGradient);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(seconds: 5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradients[index],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: widget.child, 
    );
  }
}
