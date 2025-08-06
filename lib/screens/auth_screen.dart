import 'package:flutter/material.dart';
import 'focus_area_screen.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),

            // Title
            const Text(
              'Welcome to MyDay',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            // Subtitle
            const Text(
              'Sign in to continue your journey',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 48),

            // Google Sign In
            _buildAuthButton(
              context,
              'Continue with Google',
              null, // Removed missing image reference
              Icons.g_mobiledata,
              Colors.white,
              Colors.black87,
              () => _handleGoogleSignIn(context),
            ),

            const SizedBox(height: 16),

            // Email Sign In
            _buildAuthButton(
              context,
              'Continue with Email',
              null,
              Icons.email,
              const Color(0xFF667eea),
              Colors.white,
              () => _handleEmailSignIn(context),
            ),

            const SizedBox(height: 16),

            // Anonymous Sign In
            _buildAuthButton(
              context,
              'Continue as Guest',
              null,
              Icons.person_outline,
              Colors.grey[100]!,
              Colors.black87,
              () => _handleAnonymousSignIn(context),
            ),

            const Spacer(),

            // Terms and Privacy
            Center(
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                  children: [
                    const TextSpan(text: 'By continuing, you agree to our '),
                    TextSpan(
                      text: 'Terms of Service',
                      style: TextStyle(
                        color: const Color(0xFF667eea),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    const TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: TextStyle(
                        color: const Color(0xFF667eea),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthButton(
    BuildContext context,
    String text,
    String? imagePath,
    IconData icon,
    Color backgroundColor,
    Color textColor,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey[300]!, width: 1),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (imagePath != null)
              Image.asset(imagePath, height: 24, width: 24)
            else
              Icon(icon, size: 24),
            const SizedBox(width: 12),
            Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleGoogleSignIn(BuildContext context) {
    // TODO: Implement Google Sign In
    _navigateToFocusArea(context);
  }

  void _handleEmailSignIn(BuildContext context) {
    // TODO: Implement Email Sign In
    _navigateToFocusArea(context);
  }

  void _handleAnonymousSignIn(BuildContext context) {
    // TODO: Implement Anonymous Sign In
    _navigateToFocusArea(context);
  }

  void _navigateToFocusArea(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const FocusAreaScreen()),
    );
  }
}
