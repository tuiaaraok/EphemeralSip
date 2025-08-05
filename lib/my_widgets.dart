import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable
class MainBtnWidget extends StatelessWidget {
  MainBtnWidget({super.key, required this.title, required this.onTap});
  String title;
  Function() onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Container(
        width: 356.w,
        height: 102.h,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/container/menu.png"),
            fit: BoxFit.fill,
          ),
        ),

        child: Center(child: MainTextWidget(title: title, fontSize: 28.sp)),
      ),
    );
  }
}

// ignore: must_be_immutable
class AppBarWidget extends StatelessWidget {
  AppBarWidget({super.key, required this.body});
  Widget body;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 4.h),
            blurRadius: 4.r,
            color: const Color(0xFF59173E),
          ),
        ],
        gradient: const LinearGradient(
          tileMode: TileMode.mirror,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.5, 1],
          colors: [Color(0xFF144124), Color.fromARGB(255, 57, 180, 23)],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 20.w),
        child: body,
      ),
    );
  }
}

// ignore: must_be_immutable
class MainTextWidget extends StatelessWidget {
  MainTextWidget({
    super.key,
    required this.title,
    this.fontSize = 32,
    this.fontWeight = FontWeight.w900,
    this.textAlign = TextAlign.start,
    this.isUpper = true,
  });
  String title;
  double fontSize;
  FontWeight fontWeight;
  TextAlign textAlign;
  bool isUpper;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text(
          textAlign: textAlign,
          isUpper ? title.toUpperCase() : title,
          style: GoogleFonts.leagueSpartan(
            fontSize: fontSize * 1.sp,
            fontWeight: fontWeight,
            height: 1,
            foreground:
                Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = fontSize != 32 ? 2.w : 4.w
                  ..color = const Color(0xFF553201),
          ),
        ),
        GradientText(
          textAlign: textAlign,
          isUpper ? title.toUpperCase() : title,
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.4, 0.6],
            colors: [Color(0xFFFFEF44), Color(0xFFEF8814)],
          ),
          style: GoogleFonts.leagueSpartan(
            fontSize: fontSize * 1.sp,
            fontWeight: fontWeight,
            height: 1,
          ),
        ),
      ],
    );
  }
}

// ignore: must_be_immutable
class GradientText extends StatelessWidget {
  GradientText(
    this.text, {
    super.key,
    required this.gradient,
    this.style,
    required this.textAlign,
  });

  final String text;
  final TextStyle? style;
  final Gradient gradient;

  TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback:
          (bounds) => gradient.createShader(
            Rect.fromLTWH(0, 0, bounds.width, bounds.height),
          ),
      child: Text(textAlign: textAlign, text, style: style),
    );
  }
}

// ignore: must_be_immutable
class BacgroundWidget extends StatelessWidget {
  BacgroundWidget({super.key, required this.body});
  Widget body;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/background.png"),
          fit: BoxFit.fill,
        ),
      ),

      width: double.infinity,
      height: double.infinity,
      child: body,
    );
  }
}
