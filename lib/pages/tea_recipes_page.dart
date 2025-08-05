import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tea/hive/hive_boxes.dart';
import 'package:tea/hive/model/tea_recipe_model.dart';
import 'package:tea/my_widgets.dart';
import 'package:tea/pages/new_tea_recipes_page.dart';
import 'package:tea/pages/recipe_page.dart';

class TeaRecipesPage extends StatefulWidget {
  const TeaRecipesPage({super.key});

  @override
  State<TeaRecipesPage> createState() => _TeaRecipesPageState();
}

class _TeaRecipesPageState extends State<TeaRecipesPage> {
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
                    MainTextWidget(title: "Tea recipes"),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder:
                                (BuildContext context) =>
                                    const NewTeaRecipesPage(),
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
                    Hive.box<TeaRecipeModel>(
                      HiveBoxes.teaRecipeModel,
                    ).listenable(),
                builder: (context, Box<TeaRecipeModel> box, _) {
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
                                      (BuildContext context) =>
                                          RecipePage(teaRecipeModel: toElement),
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
                                        '${toElement.name} (${toElement.contry})',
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
