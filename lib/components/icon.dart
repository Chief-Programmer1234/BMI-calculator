import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../constant.dart';

class IconWidget extends StatelessWidget {
  const IconWidget({super.key, required this.faIcon, required this.label});
  final FaIcon faIcon;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        faIcon,
        SizedBox(height: 15.0),
        Text(label, style: klabelTextStyle),
      ],
    );
  }
}
