import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';

class ResendCountdown extends StatefulWidget {
  final String Function(Object time) availableInText;
  final String resendText;
  final VoidCallback onResend;

  const ResendCountdown({
    super.key,
    required this.availableInText,
    required this.resendText,
    required this.onResend,
  });

  @override
  State<ResendCountdown> createState() => _ResendCountdownState();
}

class _ResendCountdownState extends State<ResendCountdown> {
  static const int _initialSeconds = 60;

  int _remainingSeconds = _initialSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 1) {
        timer.cancel();

        setState(() {
          _remainingSeconds = 0;
        });
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  void _resend() {
    widget.onResend();

    setState(() {
      _remainingSeconds = _initialSeconds;
    });

    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_remainingSeconds == 0) {
      return TextButton(
        onPressed: _resend,
        child: Text(
          widget.resendText,
          style: TextStyle(fontSize: 11.sp, color: AppColors.normalBlue),
        ),
      );
    }

    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');

    return Text(
      widget.availableInText('$minutes:$seconds'),
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 11.sp, color: AppColors.colorTextSecondary),
    );
  }
}
