import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_card/utils/responsive.dart';
import 'package:my_card/widgets/glass_container.dart';
import 'package:my_card/widgets/auth_input.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage>
    with SingleTickerProviderStateMixin {
  final _emailCtrl = TextEditingController();
  bool _loading = false;

  late AnimationController _animCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _scaleAnim = Tween<double>(begin: 0.92, end: 1.0)
        .animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutBack));

    _animCtrl.forward();
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  Future<void> _reset() async {
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: _emailCtrl.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Reset link sent to your email")),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = Responsive.wp(context, 90);
    final cardWidth = w > 600 ? 520.0 : w;

    return Scaffold(
      body: Stack(
        children: [
          /// 🌌 Background - Blue/Purple Subtle Neon Theme
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF020916),
                  Color(0xFF0A2342),
                  Color(0xFF1E3C72),
                  Color(0xFF2A5298),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          /// 🔙 Back Button
          SafeArea(
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          /// 🌟 Animated Glass Card
          Center(
            child: ScaleTransition(
              scale: _scaleAnim,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: GlassContainer(
                  width: cardWidth,
                  blur: 25,
                  borderRadius: 26,
                  borderGradient: const LinearGradient(
                    colors: [
                      Color(0xFF00E5FF),
                      Color(0xFF00B0FF),
                      Color(0xFF7C4DFF),
                    ],
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),

                      /// 🔥 Lottie Attention Animation
                      Lottie.asset(
                        'assets/lottie/forgot.json',
                        height: 140,
                      ),

                      const SizedBox(height: 10),

                      /// ✨ Glowing Heading
                      Text(
                        "Reset Password",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                                blurRadius: 20,
                                color: Colors.blueAccent.withOpacity(.7)),
                          ],
                        ),
                      ),

                      const SizedBox(height: 26),

                      /// 💡 Neon Email Input
                      AuthInputField(
                        controller: _emailCtrl,
                        label: "Email Address",
                        icon: Icons.email_outlined,
                      ),

                      const SizedBox(height: 24),

                      /// 🚀 Neon Send Button
                      GestureDetector(
                        onTap: _loading ? null : _reset,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              vertical: 14, horizontal: 20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.lightBlueAccent.withOpacity(.5),
                                blurRadius: 20,
                                spreadRadius: 1,
                              )
                            ],
                            gradient: LinearGradient(
                              colors: _loading
                                  ? [Colors.blueGrey, Colors.black26]
                                  : const [
                                      Color(0xFF00B0FF),
                                      Color(0xFF2979FF),
                                    ],
                            ),
                          ),
                          child: Center(
                            child: _loading
                                ? const SizedBox(
                                    height: 22,
                                    width: 22,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text(
                                    "Send Reset Link",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: .8,
                                    ),
                                  ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
