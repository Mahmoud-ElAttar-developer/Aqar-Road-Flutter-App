import 'package:flutter/material.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  const CustomAppBar(
      showLogo: true,
      showNotifications: true,
      showMessages: true,
      showProfile: true,
    ),
    );
  }
}
