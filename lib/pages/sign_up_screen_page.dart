import 'package:campus_connect/pages/sign_in_screen_page.dart';
import 'package:campus_connect/theme/theme_data.dart';
import 'package:campus_connect/utils/snackbar_display.dart';
import 'package:campus_connect/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';

class SignUpScreenPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpScreenPage> createState() => _SignUpScreenPageState();
}

class _SignUpScreenPageState extends State<SignUpScreenPage> {
  //variable declare
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController studentIdController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final _globalkey = GlobalKey<FormState>();

  bool isObscurePassword = true;
  bool isObscureConfirm = true;

  String? selectedDepartment;
  String? selectedGender;

  final List<String> departments = [
    "BSc (Hons) Computing",
    "BSc (Hons) Ethical Hacking",
    "BSc (Hons) Computer Science with AI",
  ];

  final _gap = const SizedBox(height: 8);

  //colors
  final Color _brandBlue = const Color(0xFF1565C0);
  final Color _buttonNavy = const Color(0xFF284266);
  final Color _pageBg = appPageBackgroundColor;
  final Color _bannerBg = const Color(0xFFEAF0F8);

  //dispose
  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    studentIdController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  //signup function
  void _signUp() {
    if (!_globalkey.currentState!.validate()) {
      showMySnackBar(
        context: context,
        message: "Please complete all required fields",
        color: Colors.red,
      );
      return;
    }
    showMySnackBar(context: context, message: "Account created successfully");
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const SignInScreenPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBg,
      body: SafeArea(
        child: Form(
          key: _globalkey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //top eyebrow
                  Row(
                    children: [
                      Icon(Icons.school_outlined, color: _brandBlue, size: 32),
                      const SizedBox(width: 8),
                      Text(
                        "STUDENT REGISTRATION",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: .bold,
                          letterSpacing: 0.8,
                          color: _brandBlue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  //heading
                  const Text(
                    "Make yourself at home\nCreate your account and connect with your campus.",
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.4,
                      color: Color(0xFF222222),
                    ),
                  ),
                  const SizedBox(height: 14),

                  //university banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: _bannerBg,
                      borderRadius: .circular(10),
                      border: Border.all(color: const Color(0xFFD5E1F2)),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.account_balance_outlined,
                          color: _brandBlue,
                          size: 24,
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            "Coventry University",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: .bold,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                        ),
                        const Text(
                          "Softwarica College",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: .bold,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  //form card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: .circular(14),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //student details section
                        const Text(
                          "Your Student Details",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: .bold,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        const SizedBox(height: 12),

                        //first name & last name
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "First Name",
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: .bold,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                  _gap,
                                  TextFormField(
                                    controller: firstNameController,
                                    decoration: InputDecoration(
                                      hintText: "eg. Subodh",
                                      hintStyle: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF5B6472),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 12,
                                          ),
                                      border: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFD9D9D9),
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                        borderSide: BorderSide(
                                          color: _brandBlue,
                                        ),
                                      ),
                                    ),
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return "Enter first name";
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Last Name",
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: .bold,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                  _gap,
                                  TextFormField(
                                    controller: lastNameController,
                                    decoration: InputDecoration(
                                      hintText: "eg. Pandeya",
                                      hintStyle: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF5B6472),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 12,
                                          ),
                                      border: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFD9D9D9),
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                        borderSide: BorderSide(
                                          color: _brandBlue,
                                        ),
                                      ),
                                    ),
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return "Enter last name";
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        //student id
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Student ID",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: .bold,
                                color: Color(0xFF1A1A1A),
                              ),
                            ),
                            _gap,
                            TextFormField(
                              controller: studentIdController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: "e.g. 240677",
                                hintStyle: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF5B6472),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: .circular(10),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: .circular(10),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD9D9D9),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: .circular(10),
                                  borderSide: BorderSide(color: _brandBlue),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter student ID";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        //department
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Department",
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: .bold,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                  _gap,
                                  DropdownButtonFormField<String>(
                                    initialValue: selectedDepartment,
                                    isExpanded: true,
                                    icon: const SizedBox.shrink(),
                                    hint: const Text(
                                      "Select Department",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF5B6472),
                                      ),
                                    ),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                    decoration: InputDecoration(
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 12,
                                          ),
                                      border: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFD9D9D9),
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                        borderSide: BorderSide(
                                          color: _brandBlue,
                                        ),
                                      ),
                                    ),
                                    items: departments
                                        .map(
                                          (item) => DropdownMenuItem(
                                            value: item,
                                            child: Text(
                                              item,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (value) {
                                      setState(() {
                                        selectedDepartment = value;
                                      });
                                    },
                                    validator: (value) {
                                      if (value == null) {
                                        return "Select department";
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        //gender
                        const Text(
                          "Gender",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: .bold,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        _gap,
                        FormField<String>(
                          initialValue: selectedGender,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Select gender";
                            }
                            return null;
                          },
                          builder: (field) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RadioGroup<String>(
                                  groupValue: selectedGender,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedGender = value;
                                    });
                                    field.didChange(value);
                                  },
                                  child: Row(
                                    children: [
                                      for (final gender in [
                                        "Male",
                                        "Female",
                                        "Others",
                                      ])
                                        Expanded(
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Radio<String>(
                                                value: gender,
                                                activeColor: _brandBlue,
                                                visualDensity:
                                                    VisualDensity.compact,
                                              ),
                                              Flexible(
                                                child: Text(
                                                  gender,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Color(0xFF1A1A1A),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                if (field.hasError)
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 12,
                                      top: 4,
                                    ),
                                    child: Text(
                                      field.errorText!,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 16),

                        //account details section
                        const Text(
                          "Your Account Details",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: .bold,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        const SizedBox(height: 10),

                        //campus email
                        const Text(
                          "Campus Email",
                          style: TextStyle(
                            fontSize: 13,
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
                              fontSize: 13,
                              color: Color(0xFF5B6472),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: .circular(10),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: .circular(10),
                              borderSide: const BorderSide(
                                color: Color(0xFFD9D9D9),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: .circular(10),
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
                        const SizedBox(height: 6),
                        Text(
                          "Use your university email. We'll send you a verification link.",
                          style: TextStyle(fontSize: 11, color: _brandBlue),
                        ),
                        const SizedBox(height: 12),

                        //password & confirm password
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Password",
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: .bold,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                  _gap,
                                  TextFormField(
                                    controller: passwordController,
                                    obscureText: isObscurePassword,
                                    decoration: InputDecoration(
                                      hintText: "Create a password",
                                      hintStyle: const TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF5B6472),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 12,
                                          ),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            isObscurePassword =
                                                !isObscurePassword;
                                          });
                                        },
                                        icon: Icon(
                                          isObscurePassword
                                              ? Icons.visibility_off_outlined
                                              : Icons.visibility_outlined,
                                          size: 18,
                                          color: const Color(0xFF444444),
                                        ),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFD9D9D9),
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                        borderSide: BorderSide(
                                          color: _brandBlue,
                                        ),
                                      ),
                                    ),
                                    validator: (value) {
                                      if (value == null || value.length < 8) {
                                        return "Min 8 chars";
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Confirm Password",
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: .bold,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                  _gap,
                                  TextFormField(
                                    controller: confirmPasswordController,
                                    obscureText: isObscureConfirm,
                                    decoration: InputDecoration(
                                      hintText: "Re-enter password",
                                      hintStyle: const TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF5B6472),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 12,
                                          ),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            isObscureConfirm =
                                                !isObscureConfirm;
                                          });
                                        },
                                        icon: Icon(
                                          isObscureConfirm
                                              ? Icons.visibility_off_outlined
                                              : Icons.visibility_outlined,
                                          size: 18,
                                          color: const Color(0xFF444444),
                                        ),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFD9D9D9),
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: .circular(10),
                                        borderSide: BorderSide(
                                          color: _brandBlue,
                                        ),
                                      ),
                                    ),
                                    validator: (value) {
                                      if (value != passwordController.text) {
                                        return "Not matching";
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Use 8+ characters, including an uppercase letter, a number and a symbol",
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.35,
                            color: _brandBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  //create account button
                  GestureDetector(
                    onTap: _signUp,
                    child: AbsorbPointer(
                      child: MyButtonWidget(
                        text: "Create Account",
                        color: _buttonNavy,
                        onPressed: () {},
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  //sign in link
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignInScreenPage(),
                          ),
                        );
                      },
                      child: RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF222222),
                          ),
                          children: [
                            const TextSpan(text: "Already have an account? "),
                            TextSpan(
                              text: "Sign in",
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
