import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_example/mixin/app_locale.dart';
import 'package:flutter_localization/flutter_localization.dart';

class MotivationalCenter {

  static String getRandom(BuildContext context) {
    final List<String> motivationalKeys = [
      AppLocale.motivationalSentence1,
      AppLocale.motivationalSentence2,
      AppLocale.motivationalSentence3,
      AppLocale.motivationalSentence4,
      AppLocale.motivationalSentence5,
    ];
    final randomKey =
        motivationalKeys[Random().nextInt(motivationalKeys.length)];

    return randomKey.getString(context);
  }
}
