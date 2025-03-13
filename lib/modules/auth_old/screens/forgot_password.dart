import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/has_title_w_img_scafold.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  @override
  Widget build(BuildContext context) {
    return const HasTitleWImgScafold(
      title: 'Forgot Password',
      contentDesc:
          'We will send you a link that you can use to change your password securely.',
      child: Text('a'),
    );
  }
}
