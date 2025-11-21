import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_card/utils/responsive.dart';
import 'package:my_card/widgets/glass_container.dart';
import 'package:my_card/widgets/auth_input.dart';   // <--- NEW reusable input

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage>
    with SingleTickerProviderStateMixin {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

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

    _scaleAnim = Tween<double>(begin: 0.95, end: 1.0)
        .animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutBack));

    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  Future<void> _signup() async {
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);

    try {
      final auth = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text.trim(),
      );

      await FirebaseFirestore.instance
          .collection("users")
          .doc(auth.user!.uid)
          .set({
        'name': _nameCtrl.text.trim(),
        'email': _emailCtrl.text.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("Account created successfully"),
            backgroundColor: Colors.greenAccent),
      );

      Navigator.pushReplacementNamed(context, "/login");
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(e.toString()), backgroundColor: Colors.redAccent),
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
          /// 🔥 Neon Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF06021B),
                  Color(0xFF001F3F),
                  Color(0xFF190734),
                  Color(0xFF4A148C),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          /// Back Button
          SafeArea(
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          /// 🔥 Animated Signup Card
          Center(
            child: ScaleTransition(
              scale: _scaleAnim,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: GlassContainer(
                  width: cardWidth,
                  borderRadius: 26,
                  blur: 20,
                  borderGradient: const LinearGradient(
                    colors: [
                      Color(0xFF00E5FF),
                      Color(0xFF2979FF),
                      Color(0xFFFF4081),
                    ],
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),

                      /// Title
                      Text(
                        "Create New Account",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white.withOpacity(.95),
                          letterSpacing: 1,
                          shadows: [
                            Shadow(
                                blurRadius: 20,
                                color: Colors.blueAccent.withOpacity(.7))
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      /// 🔥 Reusable Glowing Inputs
                      AuthInputField(
                        controller: _nameCtrl,
                        icon: Icons.person,
                        label: "Full Name",
                      ),
                      const SizedBox(height: 14),

                      AuthInputField(
                        controller: _emailCtrl,
                        icon: Icons.email,
                        label: "Email Address",
                      ),
                      const SizedBox(height: 14),

                      AuthInputField(
                        controller: _passCtrl,
                        icon: Icons.lock,
                        label: "Password",
                        obscure: true,
                      ),

                      const SizedBox(height: 30),

                      /// 🔥 Neon Animated Signup Button
                      SizedBox(
                        width: double.infinity,
                        child: GestureDetector(
                          onTap: _loading ? null : _signup,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            padding: const EdgeInsets.symmetric(
                                vertical: 15, horizontal: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blueAccent.withOpacity(.6),
                                  blurRadius: 20,
                                  spreadRadius: 1,
                                )
                              ],
                              gradient: LinearGradient(
                                colors: _loading
                                    ? [Colors.blueGrey, Colors.grey]
                                    : const [
                                        Color(0xFF2979FF),
                                        Color(0xFF00E5FF),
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
                                      "Sign Up",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),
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
