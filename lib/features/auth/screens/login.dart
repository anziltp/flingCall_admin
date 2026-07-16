import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:hello_talk_admin/core/commens/globals.dart';
import 'package:hello_talk_admin/features/auth/screens/homepage.dart';

import '../controller/auth_controller.dart';

final signUpPasswordVisibleProvider = StateProvider<bool>((ref) => false);

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final FocusNode userFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();

  final _formKey = GlobalKey<FormState>();

  // Custom Colors
  static const Color bgColor = Color(0xFF090909);
  static const Color surfaceColor = Color(0xFF1D1012);
  static const Color glassCardColor = Color(0x992A1C1E);
  static const Color primaryColor = Color(0xFFD83B63);
  static const Color secondaryColor = Color(0xFF7C3AED);
  static const Color textWhite = Colors.white;
  static const Color textSecondary = Color(0xFFA1A1AA);
  static const Color borderColor = Color(0x14FFFFFF);

  late AnimationController _bgAnimController;

  @override
  void initState() {
    super.initState();
    _bgAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
  }

  Future<void> signInAdmin({required BuildContext context3}) async {
    if (_formKey.currentState!.validate()) {
      ref.read(authControllerProvider.notifier).signInAdmin(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
          context: context3);
    }
  }

  @override
  void dispose() {
    _bgAnimController.dispose();
    emailController.dispose();
    passwordController.dispose();
    userFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width >= 1060;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Animated Background
          _buildAnimatedBackground(size),

          // Main Content
          isDesktop ? _buildDesktopLayout(size) : _buildMobileLayout(size),
        ],
      ),
    );
  }

  Widget _buildAnimatedBackground(Size size) {
    return Stack(
      children: [
        AnimatedBuilder(
          animation: _bgAnimController,
          builder: (context, child) {
            return Positioned(
              top: size.height * 0.1 + (30 * _bgAnimController.value),
              left: size.width * 0.1 - (40 * _bgAnimController.value),
              child: Container(
                width: size.width * 0.4,
                height: size.width * 0.4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      primaryColor.withOpacity(0.12),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        AnimatedBuilder(
          animation: _bgAnimController,
          builder: (context, child) {
            return Positioned(
              bottom: size.height * 0.1 - (30 * _bgAnimController.value),
              right: size.width * 0.05 + (40 * _bgAnimController.value),
              child: Container(
                width: size.width * 0.5,
                height: size.width * 0.5,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      secondaryColor.withOpacity(0.12),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        // Glass blur over the background
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
            child: Container(color: Colors.transparent),
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopLayout(Size size) {
    return Row(
      children: [
        // LEFT SIDE (40%)
        Expanded(
          flex: 4,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.06,
              vertical: size.height * 0.1,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Center(
                    child: _buildBranding(center: true, height: 180),
                  ),
                ),
                // _buildWelcomeContent(),
                // _buildFooterInfo(),
              ],
            ),
          ).animate().fadeIn(duration: 800.ms).slideX(begin: -0.05, end: 0),
        ),

        // RIGHT SIDE (60%)
        Expanded(
          flex: 6,
          child: Center(
            child: _buildLoginCard(size.width),
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.05, end: 0),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(Size size) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildLoginCard(size.width *
                1.5), // Scale up width for mobile since it's constrained
          ],
        ),
      ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.05, end: 0),
    );
  }

  Widget _buildBranding({bool center = false, double height = 120}) {
    return Container(
      alignment: center ? Alignment.center : Alignment.centerLeft,
      child: Image.asset(
        'assets/logo/logobg1.png',
        height: height,
        fit: BoxFit.contain,
      ),
    );
  }

  // Widget _buildWelcomeContent() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         "Welcome Back",
  //         style: GoogleFonts.inter(
  //           color: textWhite,
  //           fontSize: 48,
  //           fontWeight: FontWeight.w800,
  //           height: 1.1,
  //           letterSpacing: -1.5,
  //         ),
  //       ),
  //       const SizedBox(height: 16),
  //       Text(
  //         "Manage your entire platform from\none beautiful dashboard.",
  //         style: GoogleFonts.inter(
  //           color: textSecondary,
  //           fontSize: 18,
  //           height: 1.5,
  //         ),
  //       ),
  //       const SizedBox(height: 48),
  //       _buildFeatureItem(Icons.check_circle_rounded, "Users"),
  //       const SizedBox(height: 16),
  //       _buildFeatureItem(Icons.check_circle_rounded, "Drivers"),
  //       const SizedBox(height: 16),
  //       _buildFeatureItem(Icons.check_circle_rounded, "Analytics"),
  //       const SizedBox(height: 16),
  //       _buildFeatureItem(Icons.check_circle_rounded, "Payments"),
  //       const SizedBox(height: 16),
  //       _buildFeatureItem(Icons.check_circle_rounded, "Reports"),
  //     ],
  //   );
  // }

  Widget _buildFeatureItem(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: primaryColor, size: 20),
        const SizedBox(width: 12),
        Text(
          label,
          style: GoogleFonts.inter(
            color: textWhite,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // Widget _buildFooterInfo() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         "Secure Admin Portal",
  //         style: GoogleFonts.inter(
  //           color: textWhite,
  //           fontSize: 14,
  //           fontWeight: FontWeight.w600,
  //         ),
  //       ),
  //       const SizedBox(height: 4),
  //       Text(
  //         "Version 1.0",
  //         style: GoogleFonts.inter(
  //           color: textSecondary,
  //           fontSize: 13,
  //         ),
  //       ),
  //     ],
  //   );
  // }

  Widget _buildLoginCard(double contextWidth) {
    double cardWidth = 440;
    if (contextWidth < 480) {
      cardWidth = contextWidth * 0.95;
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          width: cardWidth,
          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 48),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: borderColor),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 40,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildBranding(center: true),
                const SizedBox(height: 32),
                Text(
                  "Admin Dashboard",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: textWhite,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Sign in to your account",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: textSecondary,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 48),
                _buildTextField(
                  controller: emailController,
                  focusNode: userFocus,
                  hintText: "Email",
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  onSubmitted: (_) {
                    userFocus.unfocus();
                    FocusScope.of(context).requestFocus(passwordFocus);
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                Consumer(
                  builder: (context, ref, child) {
                    bool passwordVisible =
                        ref.watch(signUpPasswordVisibleProvider);
                    return _buildTextField(
                      controller: passwordController,
                      focusNode: passwordFocus,
                      hintText: "Password",
                      icon: Icons.lock_outline_rounded,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: !passwordVisible,
                      autofillHints: const [AutofillHints.password],
                      onSubmitted: (_) {
                        passwordFocus.unfocus();
                        signInAdmin(context3: context);
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password is Required';
                        } else if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                      suffixIcon: IconButton(
                        onPressed: () {
                          ref
                              .read(signUpPasswordVisibleProvider.notifier)
                              .update((state) => !state);
                        },
                        icon: Icon(
                          passwordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: textSecondary,
                          size: 20,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 40),
                _buildLoginButton(),
                const SizedBox(height: 32),
                Text(
                  "By continuing you agree to Terms & Privacy Policy.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: textSecondary.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
                Center(
                  child: Text(
                    "Version $version",
                    style: GoogleFonts.inter(
                      color: textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hintText,
    required IconData icon,
    TextInputType? keyboardType,
    bool obscureText = false,
    Iterable<String>? autofillHints,
    Function(String)? onSubmitted,
    String? Function(String?)? validator,
    Widget? suffixIcon,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      obscureText: obscureText,
      autofillHints: autofillHints,
      onFieldSubmitted: onSubmitted,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: GoogleFonts.inter(color: textWhite, fontSize: 15),
      cursorColor: primaryColor,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.inter(color: textSecondary, fontSize: 15),
        prefixIcon: Icon(icon, color: textSecondary, size: 20),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: surfaceColor.withOpacity(0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      ),
    );
  }

  Widget _buildLoginButton() {
    return Consumer(
      builder: (context, ref, child) {
        return Container(
          height: 56,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              colors: [primaryColor, secondaryColor],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ElevatedButton(
            onPressed: () {
              // signInAdmin(context3: context);
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Homepage(),
                  ),
                  (route) => false);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              "Login",
              style: GoogleFonts.inter(
                color: textWhite,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ).animate().shimmer(
            duration: 3000.ms,
            color: Colors.white24,
            curve: Curves.easeInOutSine);
      },
    );
  }
}
