import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class CustomOtpField extends StatefulWidget {
  const CustomOtpField({
    super.key,
    this.length = 5,
    this.controller,
    this.onChanged,
    this.onCompleted,
    this.hasError = false,
    this.autofocus = true,
    this.enabled = true,
    this.boxSize = 50,
  });

  final int length;
  final TextEditingController? controller;

  final ValueChanged<String>? onChanged;

  final ValueChanged<String>? onCompleted;

  final bool hasError;
  final bool autofocus;
  final bool enabled;
  final double boxSize;

  @override
  State<CustomOtpField> createState() => _CustomOtpFieldState();
}

class _CustomOtpFieldState extends State<CustomOtpField> {
  late final TextEditingController _controller =
      widget.controller ?? TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_handleTextChanged);
    _focusNode.addListener(_refresh);
  }

  @override
  void dispose() {
    _controller.removeListener(_handleTextChanged);
    if (widget.controller == null) _controller.dispose();

    _focusNode.removeListener(_refresh);
    _focusNode.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  void _handleTextChanged() {
    setState(() {});

    widget.onChanged?.call(_controller.text);

    if (_controller.text.length == widget.length) {
      widget.onCompleted?.call(_controller.text);
    }
  }

  Color _borderColor(bool isActive) {
    if (widget.hasError) return AppColors.redColor;
    if (isActive) return AppColors.normalBlue;
    return AppColors.normalGold;
  }

  Widget _buildBox(int index) {
    final String text = _controller.text;
    final bool hasDigit = index < text.length;

    final int activeIndex = text.length < widget.length
        ? text.length
        : widget.length - 1;
    final bool isActive = _focusNode.hasFocus && index == activeIndex;

    return Container(
      width: widget.boxSize.w,
      height: widget.boxSize.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: _borderColor(isActive),
          width: isActive ? 1.5 : 1,
        ),
      ),
      child: hasDigit
          ? Text(
              text[index],
              style: AppTextStyles.cairoFont16BlueBoldW700(
                fontSize: 20,
                height: 1.2,
              ),
            )
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _focusNode.requestFocus(),
        child: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(widget.length, _buildBox),
            ),

            Positioned.fill(
              child: Opacity(
                opacity: 0,
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  autofocus: widget.autofocus,
                  enabled: widget.enabled,
                  keyboardType: TextInputType.number,
                  maxLength: widget.length,
                  showCursor: false,
                  enableInteractiveSelection: false,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    counterText: '',
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
