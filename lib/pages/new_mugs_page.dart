import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tea/hive/hive_boxes.dart';
import 'package:tea/hive/model/country_model.dart';
import 'package:tea/hive/model/mug_model.dart';
import 'package:tea/my_text_field.dart';
import 'package:tea/my_widgets.dart';
import 'package:tea/pages/new_ceremonies.dart';

class NewMugsPage extends StatefulWidget {
  const NewMugsPage({super.key});

  @override
  State<NewMugsPage> createState() => _NewMugsPageState();
}

class _NewMugsPageState extends State<NewMugsPage> {
  String previousText = '';
  FocusNode yearOfProductionNode = FocusNode();
  TextEditingController yearOfProductionController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController materialController = TextEditingController();
  TextEditingController usedForController = TextEditingController();
  final MenuElem countryElem = MenuElem(
    isOpen: false,
    selectedElem: "",
    listElements: [],
  );
  @override
  void initState() {
    super.initState();
    countryElem.listElements =
        Hive.box<CountryModel>(
          HiveBoxes.countryModel,
        ).values.map((toElement) => toElement.county).toSet().toList();
  }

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
                    MainTextWidget(title: "new mugs"),
                    SizedBox(width: 25.w),
                  ],
                ),
              ),
              SizedBox(height: 53.h),
              MyTextField.textFieldForm("Name", 338.w, nameController),
              SizedBox(height: 20.h),
              MyTextField.textFieldIcon(
                "Country",
                338.w,
                countryController,
                buildDropdown(
                  menu: countryElem,
                  onOpen: (value) {
                    countryElem.isOpen = value;
                    setState(() {});
                  },
                  onSelected: (value) {
                    countryController.text = value.toString();
                    setState(() {});
                  },
                ),
              ),
              SizedBox(height: 20.h),
              MyTextField.textFieldForm(
                "Year of production",
                338.w,
                yearOfProductionController,
                keyboard: TextInputType.datetime,
              ),
              SizedBox(height: 20.h),
              MyTextField.textFieldForm("Material", 338.w, materialController),
              SizedBox(height: 20.h),
              MyTextField.textFieldForm("Used for", 338.w, usedForController),
              SizedBox(height: 61.h),
              Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.paddingOf(context).bottom,
                ),
                child: MainBtnWidget(
                  title: 'Save',
                  onTap: () {
                    if (nameController.text.isNotEmpty &&
                        countryController.text.isNotEmpty &&
                        yearOfProductionController.text.isNotEmpty &&
                        materialController.text.isNotEmpty &&
                        usedForController.text.isNotEmpty) {
                      if (!Hive.box<CountryModel>(
                        HiveBoxes.countryModel,
                        // ignore: collection_methods_unrelated_type
                      ).values.contains(countryController.text)) {
                        Hive.box<CountryModel>(
                          HiveBoxes.countryModel,
                        ).add(CountryModel(county: countryController.text));
                      }
                      Hive.box<MugModel>(HiveBoxes.mugModel).add(
                        MugModel(
                          name: nameController.text,
                          country: countryController.text,
                          yearOfProduction: yearOfProductionController.text,
                          material: materialController.text,
                          usedFor: usedForController.text,
                        ),
                      );
                      Navigator.pop(context);
                    }
                    log("message");
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
