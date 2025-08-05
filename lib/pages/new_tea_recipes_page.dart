import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:tea/hive/hive_boxes.dart';
import 'package:tea/hive/model/country_model.dart';
import 'package:tea/hive/model/tea_recipe_model.dart';
import 'package:tea/hive/model/type_recipe_model.dart';
import 'package:tea/my_text_field.dart';
import 'package:tea/my_widgets.dart';
import 'package:tea/pages/new_ceremonies.dart';

class NewTeaRecipesPage extends StatefulWidget {
  const NewTeaRecipesPage({super.key});

  @override
  State<NewTeaRecipesPage> createState() => _NewTeaRecipesPageState();
}

class _NewTeaRecipesPageState extends State<NewTeaRecipesPage> {
  String previousText = '';
  FocusNode yearOfProductionNode = FocusNode();
  TextEditingController yearOfProductionController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController materialController = TextEditingController();
  TextEditingController typeController = TextEditingController();
  final MenuElem countryElem = MenuElem(
    isOpen: false,
    selectedElem: "",
    listElements: [],
  );
  final MenuElem typeElem = MenuElem(
    isOpen: false,
    selectedElem: "",
    listElements: [],
  );
  TextEditingController descriptionController = TextEditingController();
  FocusNode descriptionNode = FocusNode();
  @override
  void initState() {
    countryElem.listElements =
        Hive.box<CountryModel>(
          HiveBoxes.countryModel,
        ).values.map((toElement) => toElement.county).toSet().toList();
    typeElem.listElements =
        Hive.box<TypeRecipeModel>(
          HiveBoxes.typeRecipeModel,
        ).values.map((toElement) => toElement.type).toSet().toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BacgroundWidget(
        body: KeyboardActions(
          config: KeyboardActionsConfig(
            keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
            nextFocus: false,
            actions: [KeyboardActionsItem(focusNode: descriptionNode)],
          ),
          child: SingleChildScrollView(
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
                MyTextField.textFieldIcon(
                  "Type",
                  338.w,
                  typeController,
                  buildDropdown(
                    menu: typeElem,
                    onOpen: (value) {
                      typeElem.isOpen = value;
                      setState(() {});
                    },
                    onSelected: (value) {
                      typeController.text = value.toString();
                      setState(() {});
                    },
                  ),
                ),
                SizedBox(height: 20.h),
                MyTextField.descriptionTextFieldForm(
                  "Description",
                  338.w,
                  descriptionController,
                  descriptionNode,
                ),
                SizedBox(height: 100.h),
                Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.paddingOf(context).bottom,
                  ),
                  child: MainBtnWidget(
                    title: 'Save',
                    onTap: () {
                      if (descriptionController.text.isNotEmpty &&
                          nameController.text.isNotEmpty &&
                          countryController.text.isNotEmpty &&
                          typeController.text.isNotEmpty) {
                        if (!Hive.box<CountryModel>(
                          HiveBoxes.countryModel,
                          // ignore: collection_methods_unrelated_type
                        ).values.contains(countryController.text)) {
                          Hive.box<CountryModel>(
                            HiveBoxes.countryModel,
                          ).add(CountryModel(county: countryController.text));
                        }
                        if (!Hive.box<TypeRecipeModel>(
                          HiveBoxes.typeRecipeModel,
                          // ignore: collection_methods_unrelated_type
                        ).values.contains(typeController.text)) {
                          Hive.box<TypeRecipeModel>(
                            HiveBoxes.typeRecipeModel,
                          ).add(TypeRecipeModel(type: typeController.text));
                        }
                        Hive.box<TeaRecipeModel>(
                          HiveBoxes.teaRecipeModel,
                          // ignore: collection_methods_unrelated_type
                        ).add(
                          TeaRecipeModel(
                            contry: countryController.text,
                            name: nameController.text,
                            type: typeController.text,
                            description: descriptionController.text,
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
      ),
    );
  }
}
