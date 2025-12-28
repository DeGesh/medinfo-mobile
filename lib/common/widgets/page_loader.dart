import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:flutter/material.dart';

class PageLoader extends StatelessWidget {
  const PageLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
              children: [
                 ThemeHelper().gap(context, 0.2),
                 ThemeHelper().pageLoader()
              ],
            );
  }
}