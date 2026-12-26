import 'package:campus_connect/pages/dashboard_screen_page.dart';
import 'package:campus_connect/pages/sign_up_screen_page.dart';
import 'package:campus_connect/utils/snackbar_display.dart';
import 'package:campus_connect/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

//import 'package:material_ui/material_ui.dart';

class SignInScreenPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SignInScreenPage> createState() => _SignInScreenPageState();
}

class _SignInScreenPageState extends State<SignInScreenPage> {
  //variable declare
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _globalkey = GlobalKey<FormState>();
  bool rememberMe = false;
  bool isObscure = true;
  final _gap = const SizedBox(height: 8);

  //colors
  final Color _brandBlue = const Color(0xFF1565C0);
  final Color _buttonNavy = const Color(0xFF284266);
  // final Color _pageBg = const Color(0xFFF4F5F7);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  //login function
  void _login() {
    if (!_globalkey.currentState!.validate()) {
      showMySnackBar(
        context: context,
        message: "Please fill in all required fields",
        color: Colors.red,
      );
      return;
    }
    showMySnackBar(
      context: context,
      message: "Signed in successfully",
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardScreenPage()),
    );
  }

  // google login function
  void _googleLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardScreenPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _globalkey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.school_outlined, color: _brandBlue, size: 32),
                      const SizedBox(width: 8),
                      Text(
                        "CAMPUSCONNECT",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .bold,
                          letterSpacing: 0.8,
                          color: _brandBlue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Welcome to your campus. Your community. \nLet’s make campus life better together.",
                    style: TextStyle(
                      fontSize: 18,
                      height: 1.4,
                      color: Color(0xFF222222),
                    ),
                  ),
                  const SizedBox(height: 20),

                  //form card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: .circular(16),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //campus email
                        const Text(
                          "Campus email",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: .bold,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        _gap,
                        TextFormField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            hintText: "abc@softwarica.edu",
                            hintStyle: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF777777),
                            ),
                            prefixIcon: const Icon(
                              Icons.mail_outline,
                              color: Color(0xFF888888),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: .circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: .circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFFD9D9D9),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: .circular(12),
                              borderSide: BorderSide(color: _brandBlue),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Please enter campus email";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        //password
                        const Text(
                          "Password",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: .bold,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        _gap,
                        TextFormField(
                          controller: passwordController,
                          obscureText: isObscure,
                          decoration: InputDecoration(
                            hintText: "Enter your password",
                            hintStyle: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF777777),
                            ),
                            prefixIcon: const Icon(
                              Icons.lock_outline,
                              color: Color(0xFF888888),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  isObscure = !isObscure;
                                });
                              },
                              icon: Icon(
                                isObscure
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: const Color(0xFF666666),
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: .circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: .circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFFD9D9D9),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: .circular(12),
                              borderSide: BorderSide(color: _brandBlue),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Please enter password";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 10),

                        //remember me & forgot password
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: Checkbox(
                                    value: rememberMe,
                                    activeColor: _brandBlue,
                                    onChanged: (value) {
                                      setState(() {
                                        rememberMe = value ?? false;
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  "Remember me",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF666666),
                                  ),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                "Forgot password?",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: _brandBlue,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  //sign in button
                  GestureDetector(
                    onTap: _login,
                    child: AbsorbPointer(
                      child: MyButtonWidget(
                        text: "Sign In",
                        color: _buttonNavy,
                        onPressed: () {},
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  //or divider
                  const Row(
                    children: [
                      Expanded(
                        child: Divider(thickness: 1, color: Color(0xFFDCDFE4)),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          "or",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: .bold,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(thickness: 1, color: Color(0xFFDCDFE4)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  //continue with google button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF1A1A1A),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(14),
                        ),
                      ),
                      onPressed: _googleLogin,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/google.jpeg',
                            width: 28,
                            height: 28,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.g_mobiledata, size: 22),
                          ),
                          const SizedBox(width: 10),
                          const Flexible(
                            child: Text(
                              "Continue with Google",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  //create account link
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignUpScreenPage(),
                          ),
                        );
                      },
                      child: RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 15,
                            color: Color(0xFF222222),
                          ),
                          children: [
                            const TextSpan(text: "New to CampusConnect? "),
                            TextSpan(
                              text: "Create Account",
                              style: TextStyle(
                                color: _brandBlue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  _gap,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
