import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_no_data.dart';

class FeatureScreen extends StatelessWidget {
  const FeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: CardNoData(
            message: 'still on progress',
          ),
        ),
      ),
    );
  }
}
