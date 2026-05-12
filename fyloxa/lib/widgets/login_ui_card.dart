import 'dart:ui';
import 'package:flutter/material.dart';
import '../screen/home_screen.dart';
import '../services/auth_service.dart';

class LoginCard extends StatefulWidget {
  const LoginCard({super.key});

  @override
  State<LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends State<LoginCard> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  bool otpSent = false;
  bool loading = false;

  String countryCode = "+91";

  final List<String> images = [
    "https://res.cloudinary.com/dieboinjz/image/upload/v1778100832/ideogram-v3.0_A_highly_attractive_premium_fitness_app_background_confident_young_athlete_in_a_-0_nokkn3.png",
  ];

  /// SEND OTP
  void sendOTP() async {
    final phone = phoneController.text.trim();

    if (phone.isEmpty || phone.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter valid mobile number"),
        ),
      );
      return;
    }

    setState(() => loading = true);

    final result = await AuthService.sendOtp(phone);

    setState(() => loading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result["message"]),
      ),
    );

    if (result["success"]) {
      setState(() {
        otpSent = true;
      });
    }
  }

  /// VERIFY OTP
  void verifyOTP() async {
    final otp = otpController.text.trim();
    final phone = phoneController.text.trim();

    if (otp.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter OTP"),
        ),
      );
      return;
    }

    setState(() => loading = true);

    final result = await AuthService.verifyOtp(
      phone,
      otp,
    );

    setState(() => loading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result["message"]),
      ),
    );

    if (result["success"]) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomePage(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    final keyboard = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFF030712),

      body: Stack(
        children: [

          /// BACKGROUND
          SizedBox(
            height: h,
            width: w,
            child: Stack(
              children: [

                /// IMAGE
                Positioned.fill(
                  child: Image.network(
                    images[0],
                    fit: BoxFit.cover,
                  ),
                ),

                /// OVERLAY
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.15),
                          Colors.black.withOpacity(0.45),
                          const Color(0xFF030712),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// MAIN CONTENT
          SafeArea(
            child: Padding(
              padding: EdgeInsets.only(bottom: keyboard),

              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),

                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: h - MediaQuery.of(context).padding.top,
                  ),

                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),

                    child: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          const SizedBox(height: 10),

                          /// TOP BAR
                          Row(
                            children: [

                              Container(
                                height: 42,
                                width: 42,

                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),

                                  color: Colors.white.withOpacity(0.08),

                                  image: const DecorationImage(
                                    image: NetworkImage(
                                      "https://res.cloudinary.com/dieboinjz/image/upload/v1778441285/imagefyloca_ffgvfp.jpg",
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 10),

                              const Text(
                                "FITPRO",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const Spacer(),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),

                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),

                                  color: Colors.white.withOpacity(0.05),

                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.08),
                                  ),
                                ),

                                child: const Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,

                                  children: [

                                    Text(
                                      "STAY STRONG",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    SizedBox(height: 2),

                                    Text(
                                      "BE UNSTOPPABLE",
                                      style: TextStyle(
                                        color: Color(0xFF38BDF8),
                                        fontSize: 8,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const Spacer(),

                          /// TITLE
                          const Text(
                            "WELCOME",
                            style: TextStyle(
                              color: Color(0xFF60A5FA),
                              letterSpacing: 6,
                              fontSize: 24,
                            ),
                          ),

                          const Text(
                            "BACK",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 72,
                              fontWeight: FontWeight.w900,
                              height: 0.9,
                            ),
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            "Stronger every day,\nbetter every rep.",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 15,
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 28),

                          /// LOGIN CARD
                          ClipRRect(
                            borderRadius: BorderRadius.circular(28),

                            child: BackdropFilter(
                              filter: ImageFilter.blur(
                                sigmaX: 18,
                                sigmaY: 18,
                              ),

                              child: Container(
                                padding: const EdgeInsets.all(22),

                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(28),

                                  color: const Color(0xFF0F172A)
                                      .withOpacity(0.72),

                                  border: Border.all(
                                    color:
                                        Colors.white.withOpacity(0.08),
                                  ),
                                ),

                                child: Column(
                                  children: [

                                    /// LOGIN TITLE
                                    Row(
                                      children: [

                                        Container(
                                          padding:
                                              const EdgeInsets.all(12),

                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(
                                                    14),

                                            color: Colors.white
                                                .withOpacity(0.05),
                                          ),

                                          child: const Icon(
                                            Icons.person_outline,
                                            color: Colors.white,
                                          ),
                                        ),

                                        const SizedBox(width: 14),

                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,

                                          children: [

                                            const Text(
                                              "LOGIN TO",
                                              style: TextStyle(
                                                color:
                                                    Colors.white54,
                                                fontSize: 12,
                                                letterSpacing: 1,
                                              ),
                                            ),

                                            const SizedBox(height: 2),

                                            Text(
                                              otpSent
                                                  ? "VERIFY OTP"
                                                  : "YOUR ACCOUNT",

                                              style:
                                                  const TextStyle(
                                                color:
                                                    Color(0xFF38BDF8),
                                                fontWeight:
                                                    FontWeight.bold,
                                                fontSize: 22,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 24),

                                    /// INPUT
                                    otpSent
                                        ? glassField(
                                            child: Row(
                                              children: [

                                                const Icon(
                                                  Icons.lock_outline,
                                                  color: Colors.white70,
                                                  size: 22,
                                                ),

                                                const SizedBox(width: 12),

                                                Expanded(
                                                  child: TextField(
                                                    controller:
                                                        otpController,

                                                    keyboardType:
                                                        TextInputType
                                                            .number,

                                                    style:
                                                        const TextStyle(
                                                      color:
                                                          Colors.white,
                                                      fontSize: 16,
                                                    ),

                                                    cursorColor:
                                                        Colors.white,

                                                    decoration:
                                                        InputDecoration(
                                                      border:
                                                          InputBorder
                                                              .none,

                                                      hintText:
                                                          "Enter OTP",

                                                      hintStyle:
                                                          TextStyle(
                                                        color: Colors
                                                            .white
                                                            .withOpacity(
                                                                0.45),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )

                                        : glassField(
                                            child: Row(
                                              children: [

                                                const Text(
                                                  "🇮🇳",
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                  ),
                                                ),

                                                const SizedBox(width: 6),

                                                Text(
                                                  countryCode,

                                                  style:
                                                      const TextStyle(
                                                    color:
                                                        Colors.white,

                                                    fontWeight:
                                                        FontWeight
                                                            .w600,
                                                  ),
                                                ),

                                                const Icon(
                                                  Icons.arrow_drop_down,
                                                  color:
                                                      Colors.white70,
                                                ),

                                                const SizedBox(width: 10),

                                                Container(
                                                  width: 1,
                                                  height: 22,
                                                  color:
                                                      Colors.white24,
                                                ),

                                                const SizedBox(width: 12),

                                                Expanded(
                                                  child: TextField(
                                                    controller:
                                                        phoneController,

                                                    keyboardType:
                                                        TextInputType
                                                            .phone,

                                                    style:
                                                        const TextStyle(
                                                      color:
                                                          Colors.white,
                                                    ),

                                                    decoration:
                                                        InputDecoration(
                                                      border:
                                                          InputBorder
                                                              .none,

                                                      hintText:
                                                          "Enter Mobile Number",

                                                      hintStyle:
                                                          TextStyle(
                                                        color: Colors
                                                            .white
                                                            .withOpacity(
                                                                0.45),
                                                      ),
                                                    ),
                                                  ),
                                                ),

                                                const Icon(
                                                  Icons.call_outlined,
                                                  color:
                                                      Colors.white70,
                                                ),
                                              ],
                                            ),
                                          ),

                                    const SizedBox(height: 20),

                                    /// BUTTON
                                    SizedBox(
                                      width: double.infinity,
                                      height: 58,

                                      child: ElevatedButton(
                                        style:
                                            ElevatedButton.styleFrom(
                                          backgroundColor:
                                              const Color(
                                                  0xFF31C8FF),

                                          elevation: 0,

                                          shape:
                                              RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius
                                                    .circular(18),
                                          ),
                                        ),

                                        onPressed: loading
                                            ? null
                                            : (otpSent
                                                ? verifyOTP
                                                : sendOTP),

                                        child: loading
                                            ? const CircularProgressIndicator(
                                                color: Colors.black,
                                              )

                                            : Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .center,

                                                children: [

                                                  Text(
                                                    otpSent
                                                        ? "VERIFY OTP"
                                                        : "SEND OTP",

                                                    style:
                                                        const TextStyle(
                                                      color:
                                                          Colors.black,

                                                      fontWeight:
                                                          FontWeight
                                                              .bold,

                                                      letterSpacing:
                                                          1,
                                                    ),
                                                  ),

                                                  const SizedBox(
                                                      width: 12),

                                                  Container(
                                                    height: 28,
                                                    width: 28,

                                                    decoration:
                                                        const BoxDecoration(
                                                      color: Color(
                                                          0xFF0F172A),

                                                      shape: BoxShape
                                                          .circle,
                                                    ),

                                                    child:
                                                        const Icon(
                                                      Icons
                                                          .arrow_forward_ios,

                                                      color:
                                                          Colors.white,

                                                      size: 14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                      ),
                                    ),

                                    const SizedBox(height: 20),

                                    /// OR
                                    Row(
                                      children: [

                                        Expanded(
                                          child: Divider(
                                            color: Colors.white
                                                .withOpacity(0.1),
                                          ),
                                        ),

                                        Padding(
                                          padding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 12,
                                          ),

                                          child: Text(
                                            "OR",

                                            style: TextStyle(
                                              color: Colors.white
                                                  .withOpacity(
                                                      0.55),
                                            ),
                                          ),
                                        ),

                                        Expanded(
                                          child: Divider(
                                            color: Colors.white
                                                .withOpacity(0.1),
                                          ),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 20),

                                    /// SOCIAL BUTTONS
                                    Row(
                                      children: [

                                        Expanded(
                                          child: socialButton(
                                            image:
                                                "https://cdn-icons-png.flaticon.com/512/2991/2991148.png",

                                            text: "",
                                          ),
                                        ),

                                        const SizedBox(width: 12),

                                        Expanded(
                                          child: socialButton(
                                            icon: Icons.email_outlined,

                                            text: "",
                                          ),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 22),

                                    /// FEATURES
                                    const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment
                                              .spaceBetween,

                                      children: [

                                        FeatureWidget(
                                          icon: Icons.shield_outlined,

                                          title: "Secure & Safe",

                                          subtitle:
                                              "Your data is 100%\nprotected",
                                        ),

                                        FeatureWidget(
                                          icon:
                                              Icons.bar_chart_outlined,

                                          title: "Track Progress",

                                          subtitle:
                                              "Monitor & achieve\nyour goals",
                                        ),

                                        FeatureWidget(
                                          icon:
                                              Icons.emoji_events_outlined,

                                          title: "Stay Motivated",

                                          subtitle:
                                              "Daily tips to keep\nyou going",
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget glassField({required Widget child}) {
    return Container(
      height: 60,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 14),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withOpacity(0.05),
      ),

      child: child,
    );
  }

  Widget socialButton({
    String? image,
    IconData? icon,
    required String text,
  }) {
    return Container(
      height: 54,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),

        color: Colors.white.withOpacity(0.05),

        border: Border.all(
          color: Colors.white.withOpacity(0.08),
        ),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          image != null
              ? Image.network(image, height: 20)

              : Icon(
                  icon,
                  color: Colors.white,
                  size: 20,
                ),

          const SizedBox(width: 10),

          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Icon(
          icon,
          color: const Color(0xFF38BDF8),
          size: 22,
        ),

        const SizedBox(height: 8),

        Text(
          title,
          textAlign: TextAlign.center,

          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          subtitle,
          textAlign: TextAlign.center,

          style: TextStyle(
            color: Colors.white.withOpacity(0.5),
            fontSize: 9,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}