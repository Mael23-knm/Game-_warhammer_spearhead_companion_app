// Copyright 2024 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';

abstract final class AppColors {
  static const bgColor1 = Color(0xFFE8E9F3);
  static const textColor1 = Color(0xFF230007);
  static const highlightTextColor1 = Color(0xFFD2BF55);
  static const highlightBorderColor1 = Color(0xFFD2BF55);
  static const highlightBgColor1 = Color(0xFF0D00A4);
  static const highlightBorderColor2 = Color(0xFF0D00A4);
  static const appBgColor1 = Color(0xFF95969D);
  static const darkerAppBgColor = Color.fromARGB(255, 65, 66, 69);
  static const darkerAppTextColor = Color.fromARGB(255, 255, 255, 255);

  static const darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.bgColor1,
    onPrimary: AppColors.textColor1,
    secondary: AppColors.highlightBgColor1,
    onSecondary: AppColors.highlightTextColor1,
    surface: AppColors.appBgColor1,
    onSurface: AppColors.textColor1,
    error: Colors.black,
    onError: Colors.red,
  );
}
