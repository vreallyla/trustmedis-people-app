import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:trustmedis_careezy/styles/text.dart';
import 'package:trustmedis_careezy/common/widgets/logos/logo_1.dart';

class AuthScafold extends StatelessWidget {
  const AuthScafold({
    super.key,
    required this.child,
    required this.footer,
    required this.title,
    required this.description,
  });

  final Widget child;
  final Widget footer;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          Expanded(
              child: Container(
            color: defaultColors['authBg'],
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Container(
                alignment: Alignment.topLeft,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Text(
                      //   'data',
                      //   style: TextStyle(
                      //       color:
                      //           Theme.of(context).colorScheme.inversePrimary),
                      // ),
                      const Logo1(),
                      const SizedBox(
                        height: 36,
                      ),
                      Text(title, style: textTitlePrimary),
                      const SizedBox(
                        height: 8,
                      ),
                      RichText(
                        softWrap: true,
                        textAlign: TextAlign.justify,
                        text:
                            TextSpan(style: textDescPrimary, text: description),
                      ),
                      const SizedBox(
                        height: 26,
                      ),
                      child
                    ]),
              ),
            ),
          )),
          Container(
            color: defaultColors['authFooter'],
            alignment: Alignment.center,
            height: 92,
            child: footer,
          )
        ],
      )),
    );
  }
}
