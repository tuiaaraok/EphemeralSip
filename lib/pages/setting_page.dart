import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:tea/my_widgets.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BacgroundWidget(
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(
                width: 356.w,
                height: 284.h,
                child: Stack(
                  children: [
                    Center(
                      child: Image.asset(
                        "assets/menu_image.png",
                        width: 297.w,
                        height: 284.h,
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Image.asset("assets/container/home.png"),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 75.h),
              SizedBox(
                height: 344.h,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MainBtnWidget(
                      title: 'Contact us',
                      onTap: () async {
                        String? encodeQueryParameters(
                          Map<String, String> params,
                        ) {
                          return params.entries
                              .map(
                                (MapEntry<String, String> e) =>
                                    '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
                              )
                              .join('&');
                        }

                        // ···
                        final Uri emailLaunchUri = Uri(
                          scheme: 'mailto',
                          path: 'ahsentarhankan@icloud.com',
                          query: encodeQueryParameters(<String, String>{
                            '': '',
                          }),
                        );
                        try {
                          if (await canLaunchUrl(emailLaunchUri)) {
                            await launchUrl(emailLaunchUri);
                          } else {
                            throw Exception("Could not launch $emailLaunchUri");
                          }
                        } catch (e) {
                          log(
                            'Error launching email client: $e',
                          ); // Log the error
                        }
                      },
                    ),
                    MainBtnWidget(
                      title: 'Privacy policy',
                      onTap: () async {
                        final Uri url = Uri.parse(
                          'https://docs.google.com/document/d/1i4FgacQWDvSKqdB2E1adUEbaH-AGDxB4HniVYM4Jn6w/mobilebasic',
                        );
                        if (!await launchUrl(url)) {
                          throw Exception('Could not launch $url');
                        }
                      },
                    ),
                    MainBtnWidget(
                      title: 'Rate us',
                      onTap: () async {
                        InAppReview.instance.openStoreListing(
                          appStoreId: '6749518586',
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
