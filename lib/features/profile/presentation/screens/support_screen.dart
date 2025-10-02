import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  Future<void> _openTelegram(BuildContext context, String username) async {
    final tgUri = Uri.parse('tg://resolve?domain=$username');
    final webUri = Uri.parse('https://t.me/$username');

    try {
      if (await canLaunchUrl(tgUri)) {
        await launchUrl(tgUri);
      } else {
        await launchUrl(webUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(const SnackBar(content: Text("Could not open Telegram")));
    }
  }

  void _copyUsername(BuildContext context, String username) {
    Clipboard.setData(ClipboardData(text: '@$username'));
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Copied @$username")));
  }

  @override
  Widget build(BuildContext context) {
    final accounts = [
      {"name": "Azizbek Ahmadaliyev", "username": "ahmadaliyev_11"},
      {"name": "Mirfarrux Mirazizov", "username": "Mirfarrux_x"},
      {"name": "Iskandar Nomozov", "username": "Iskandar_8079"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "support".tr(),
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(15.sp),
        itemCount: accounts.length,
        separatorBuilder: (_, __) => SizedBox(height: 15.h),
        itemBuilder: (context, i) {
          final acc = accounts[i];
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.deepPurple, width: 1.2),
            ),
            child: ListTile(
              leading: CircleAvatar(
                radius: 22.r,
                backgroundColor: AppColors.blue,
                child: Icon(Icons.send, color: AppColors.mainWhite),
              ),
              title: Text(
                acc["name"]!,
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w800),
              ),
              subtitle: Text(
                '@${acc["username"]}',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.grey,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.copy),
                    onPressed: () => _copyUsername(context, acc["username"]!),
                  ),
                  IconButton(
                    icon: Icon(Icons.open_in_new),
                    onPressed: () => _openTelegram(context, acc["username"]!),
                  ),
                ],
              ),
              onTap: () => _openTelegram(context, acc["username"]!),
            ),
          );
        },
      ),
    );
  }
}
