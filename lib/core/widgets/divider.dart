import 'package:flutter/material.dart';

class DividerRow extends StatelessWidget {
  const DividerRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(height: 1, indent: 16, color: Colors.grey, endIndent: 16);
  }
}
