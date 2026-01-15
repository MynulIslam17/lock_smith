
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_text_style.dart';

/// helder widget

Widget buildTitleSubTitle(String title, String subTitle) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: AppTextStyle.sub_h1_24()),
      const SizedBox(height: 12),
      Text(subTitle, style: AppTextStyle.body_3_12(color: Colors.grey)),
    ],
  );
}