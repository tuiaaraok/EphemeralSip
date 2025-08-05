import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tea/my_widgets.dart';
import 'package:tea/pages/inventory_tracker_page.dart';
import 'package:tea/pages/my_ceremonies_page.dart';
import 'package:tea/pages/my_mugs_page.dart';
import 'package:tea/pages/setting_page.dart';
import 'package:tea/pages/tea_recipes_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BacgroundWidget(
        body: Padding(
          padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => const SettingPage(),
                      ),
                    );
                  },
                  child: Image.asset("assets/container/settings.png"),
                ),
              ),
              SizedBox(height: 30.h),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MainBtnWidget(
                      title: 'Tea recipes',
                      onTap: () {
                        log("message");
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder:
                                (BuildContext context) =>
                                    const TeaRecipesPage(),
                          ),
                        );
                      },
                    ),
                    MainBtnWidget(
                      title: 'My mugs',
                      onTap: () {
                        log("message");
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder:
                                (BuildContext context) => const MyMugsPage(),
                          ),
                        );
                      },
                    ),
                    MainBtnWidget(
                      title: 'My ceremonies',
                      onTap: () {
                        log("message");
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder:
                                (BuildContext context) =>
                                    const MyCeremoniesPage(),
                          ),
                        );
                      },
                    ),
                    MainBtnWidget(
                      title: 'Inventory tracker',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder:
                                (BuildContext context) =>
                                    const InventoryTrackerPage(),
                          ),
                        );
                        log("message");
                      },
                    ),
                  ],
                ),
              ),
              Image.asset("assets/menu_image.png", width: 297.w, height: 284.h),
            ],
          ),
        ),
      ),
    );
  }
}
