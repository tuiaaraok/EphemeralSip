import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tea/hive/hive_boxes.dart';
import 'package:tea/hive/model/mug_model.dart';
import 'package:tea/my_widgets.dart';
import 'package:tea/pages/new_mugs_page.dart';

class MyMugsPage extends StatefulWidget {
  const MyMugsPage({super.key});

  @override
  State<MyMugsPage> createState() => _MyMugsPageState();
}

class _MyMugsPageState extends State<MyMugsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BacgroundWidget(
        body: SingleChildScrollView(
          child: Column(
            children: [
              AppBarWidget(
                body: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: SvgPicture.asset("assets/icons/arrow_back.svg"),
                    ),
                    MainTextWidget(title: "My mugs"),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder:
                                (BuildContext context) => const NewMugsPage(),
                          ),
                        );
                      },
                      child: SvgPicture.asset("assets/icons/add.svg"),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 47.h),

              ValueListenableBuilder(
                valueListenable:
                    Hive.box<MugModel>(HiveBoxes.mugModel).listenable(),
                builder: (context, Box<MugModel> box, _) {
                  return Column(
                    children:
                        box.values.toList().asMap().entries.map((entry) {
                          final toElement = entry.value;
                          return Container(
                            width: 334.w,
                            padding: EdgeInsets.only(
                              top: 32.63.h,
                              bottom: 31.62.w,
                              left: 20.w,
                              right: 20.w,
                            ),
                            margin: EdgeInsets.only(bottom: 24.h),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage("assets/container/mugs.png"),
                                fit: BoxFit.fill,
                              ),
                            ),
                            child: Column(
                              children: [
                                MainTextWidget(
                                  title:
                                      '${toElement.name} "${toElement.usedFor}"',
                                  fontSize: 20.19.sp,
                                  textAlign: TextAlign.center,
                                  fontWeight: FontWeight.w400,
                                ),
                                MainTextWidget(
                                  title:
                                      '(${toElement.country}, ${toElement.yearOfProduction})',
                                  fontSize: 20.19.sp,
                                  textAlign: TextAlign.center,
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
