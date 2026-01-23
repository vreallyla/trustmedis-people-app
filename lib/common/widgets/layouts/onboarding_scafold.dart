import 'dart:io';

import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/styles/text.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/logos/logo_1.dart';

class OnboardingScafold extends StatelessWidget {
  const OnboardingScafold({
    super.key,
    required this.title,
    required this.description,
    this.buttonWidth,
    required this.buttonText,
    this.buttonAction,
  });

  final String title;
  final String description;
  final String buttonText;
  final double? buttonWidth;
  final void Function()? buttonAction;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: Platform.isAndroid,
        child: Column(
          children: <Widget>[
            Stack(
              children: [
                // placeholder -> img
                Container(
                  color: Colors.grey[300],
                  height: 489,
                  child: const Placeholder(strokeWidth: 0.5),
                ),
                Container(
                    padding: const EdgeInsets.only(left: 24, top: 40),
                    child: const Logo1()),
              ],
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: textTitleSecondary,
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      RichText(
                        softWrap: true,
                        textAlign: TextAlign.justify,
                        text: TextSpan(
                            style: const TextStyle(
                                color: Colors.black87,
                                fontSize: 14.0,
                                wordSpacing: 2,
                                letterSpacing: 1),
                            text: description),
                      ),
                      const SizedBox(
                        height: 25,
                      ),
                      Container(
                        alignment: Alignment.centerRight,
                        child: ButtonPrimary(
                          width: buttonWidth,
                          textButton: buttonText,
                          onPressed: buttonAction,
                        ),
                      )
                    ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
