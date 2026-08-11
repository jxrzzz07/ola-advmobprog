import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';
import '../widgets/custom_text.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeProvider>();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 20.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Card(
              child: ListTile(
                leading: Icon(
                  themeModel.isDark
                      ? Icons.dark_mode
                      : Icons.light_mode,
                ),
                title: CustomText(
                  text: 'Dark Mode',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                subtitle: CustomText(
                  text: themeModel.isDark
                      ? 'Dark theme is enabled'
                      : 'Light theme is enabled',
                  fontSize: 12.sp,
                ),
                trailing: Switch(
                  value: themeModel.isDark,
                  onChanged: (_) {
                    themeModel.toggleTheme();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}