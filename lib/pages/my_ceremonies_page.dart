import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tea/hive/hive_boxes.dart';
import 'package:tea/hive/model/ceremonie_model.dart';
import 'package:tea/my_widgets.dart';
import 'package:tea/pages/new_ceremonies.dart';

class MyCeremoniesPage extends StatefulWidget {
  const MyCeremoniesPage({super.key});

  @override
  State<MyCeremoniesPage> createState() => _MyCeremoniesPageState();
}

class _MyCeremoniesPageState extends State<MyCeremoniesPage> {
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
                      onTap: () => Navigator.pop(context),
                      child: SvgPicture.asset("assets/icons/arrow_back.svg"),
                    ),
                    MainTextWidget(title: "my ceremonies"),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (BuildContext context) => NewCeremonies(),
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
                    Hive.box<CeremonieModel>(
                      HiveBoxes.ceremonieModel,
                    ).listenable(),
                builder: (context, Box<CeremonieModel> box, _) {
                  return Column(
                    children:
                        box.values.toList().asMap().entries.map((entry) {
                          final toElement = entry.value;

                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder:
                                      (BuildContext context) => NewCeremonies(
                                        ceremonieModel: toElement,
                                      ),
                                ),
                              );
                            },
                            child: Container(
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
                                  image: AssetImage(
                                    "assets/container/mugs.png",
                                  ),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              child: SizedBox(
                                width: 100.w,
                                child: Center(
                                  child: MainTextWidget(
                                    title:
                                        '${toElement.name} (${toElement.country})',
                                    fontSize: 28.sp,
                                    textAlign: TextAlign.center,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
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
