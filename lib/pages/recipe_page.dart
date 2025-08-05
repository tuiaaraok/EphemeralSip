import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tea/hive/model/tea_recipe_model.dart';
import 'package:tea/my_widgets.dart';

// ignore: must_be_immutable
class RecipePage extends StatefulWidget {
  RecipePage({super.key, required this.teaRecipeModel});
  TeaRecipeModel teaRecipeModel;
  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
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
                    SizedBox(width: 20.w),
                  ],
                ),
              ),
              SizedBox(height: 47.h),
              Container(
                width: 334.w,
                padding: EdgeInsets.only(
                  top: 64.63.h,
                  bottom: 74.63.h,
                  left: 25.w,
                  right: 25.h,
                ),
                margin: EdgeInsets.only(bottom: 24.h),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/container/recipe.png"),
                    fit: BoxFit.fill,
                  ),
                ),
                child: SizedBox(
                  width: 100.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: MainTextWidget(
                          title: widget.teaRecipeModel.name,
                          fontSize: 28.sp,
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      MainTextWidget(
                        title: 'Country: ${widget.teaRecipeModel.contry}',
                        fontSize: 18.sp,
                        textAlign: TextAlign.start,
                        fontWeight: FontWeight.w900,
                      ),
                      SizedBox(height: 10.h),
                      MainTextWidget(
                        title: widget.teaRecipeModel.type,
                        fontSize: 18.sp,
                        textAlign: TextAlign.start,
                        fontWeight: FontWeight.w900,
                      ),
                      SizedBox(height: 21.h),
                      Text(
                        textAlign: TextAlign.center,
                        widget.teaRecipeModel.description,
                        style: GoogleFonts.leagueSpartan(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                          height: 1.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
