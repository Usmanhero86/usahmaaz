import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottiePreLoader extends StatefulWidget {
  const LottiePreLoader({super.key});

  @override
  State<LottiePreLoader> createState() => _LottiePreLoaderState();
}

class _LottiePreLoaderState extends State<LottiePreLoader> {
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: Center(
        child: _hasError
            ? _buildFallbackLoader()
            : Lottie.asset(
          'assets/animations/loader.json',
          height: 120,
          width: 120,
          repeat: true,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() {
                  _hasError = true;
                });
              }
            });
            return _buildFallbackLoader();
          },
        ),
      ),
    );
  }

  Widget _buildFallbackLoader() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircularProgressIndicator(),
        SizedBox(height: 16),
        Text(
          'Loading...',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

}