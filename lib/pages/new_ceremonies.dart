import 'dart:developer';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:tea/hive/hive_boxes.dart';
import 'package:tea/hive/model/ceremonie_model.dart';
import 'package:tea/hive/model/country_model.dart';
import 'package:tea/my_text_field.dart';
import 'package:tea/my_widgets.dart';

// ignore: must_be_immutable
class NewCeremonies extends StatefulWidget {
  NewCeremonies({super.key, this.ceremonieModel});
  CeremonieModel? ceremonieModel;
  @override
  State<NewCeremonies> createState() => _NewCeremoniesState();
}

class _NewCeremoniesState extends State<NewCeremonies> {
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
    if (widget.ceremonieModel != null) {
      countryElem.selectedElem = widget.ceremonieModel!.country;
      nameController.text = widget.ceremonieModel!.name;
      countryController.text = widget.ceremonieModel!.country;
      descriptionController.text = widget.ceremonieModel!.description;
      timeController.text = widget.ceremonieModel!.time;
      widget.ceremonieModel!.steps.map(
        (toElement) => listSteps.add(TextEditingController(text: toElement)),
      );
      widget.ceremonieModel!.inventory.map(
        (toElement) =>
            listInventory.add(TextEditingController(text: toElement)),
      );
    }
  }

  TextEditingController countryController = TextEditingController();
  TextEditingController timeController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  FocusNode descriptionNode = FocusNode();
  List<TextEditingController> listInventory = [];
  List<TextEditingController> listSteps = [];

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
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: SvgPicture.asset("assets/icons/arrow_back.svg"),
                      ),
                      SizedBox(width: 25.w),
                      MainTextWidget(title: "new ceremonies"),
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
                  "Time",
                  338.w,
                  timeController,
                  keyboard: TextInputType.datetime,
                ),
                SizedBox(height: 20.h),
                MyTextField.descriptionTextFieldForm(
                  "Description",
                  338.w,
                  descriptionController,
                  descriptionNode,
                ),
                SizedBox(height: 53.h),
                MainTextWidget(title: "inventory"),
                SizedBox(height: 20.h),
                ...listInventory.map((toElement) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 20.h),
                    child: MyTextField.textFieldForm("Name", 338.w, toElement),
                  );
                }),
                if (widget.ceremonieModel == null)
                  GestureDetector(
                    onTap: () {
                      listInventory.add(TextEditingController());
                      setState(() {});
                    },
                    child: Image.asset("assets/container/add_ceremonies.png"),
                  ),
                SizedBox(height: 30.h),
                MainTextWidget(title: "STEPS"),
                SizedBox(height: 20.h),
                ...listSteps.map((toElement) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 20.h),
                    child: MyTextField.textFieldForm("Name", 338.w, toElement),
                  );
                }),
                if (widget.ceremonieModel == null)
                  GestureDetector(
                    onTap: () {
                      listSteps.add(TextEditingController());
                      setState(() {});
                    },
                    child: Image.asset("assets/container/add_ceremonies.png"),
                  ),
                SizedBox(height: 90.h),
                if (widget.ceremonieModel == null)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.paddingOf(context).bottom,
                    ),
                    child: MainBtnWidget(
                      title: 'Save',
                      onTap: () {
                        if (nameController.text.isNotEmpty &&
                            countryController.text.isNotEmpty &&
                            timeController.text.isNotEmpty &&
                            descriptionController.text.isNotEmpty) {
                          List<String> inventoryList =
                              listInventory
                                  .map((toElement) => toElement.text)
                                  .toList();
                          List<String> stepList =
                              listSteps
                                  .map((toElement) => toElement.text)
                                  .toList();
                          if (!Hive.box<CountryModel>(
                            HiveBoxes.countryModel,
                          // ignore: collection_methods_unrelated_type
                          ).values.contains(countryController.text)) {
                            Hive.box<CountryModel>(
                              HiveBoxes.countryModel,
                            ).add(CountryModel(county: countryController.text));
                          }
                          //
                          Hive.box<CeremonieModel>(
                            HiveBoxes.ceremonieModel,
                          ).add(
                            CeremonieModel(
                              name: nameController.text,
                              country: countryController.text,
                              time: timeController.text,
                              description: descriptionController.text,
                              inventory: inventoryList,
                              steps: stepList,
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

Widget buildDropdown({
  required MenuElem menu,
  required Function(bool) onOpen,
  required Function(String) onSelected,
}) {
  return DropdownButtonHideUnderline(
    child: DropdownButton2(
      onChanged: (value) {
        onSelected(value.toString());
      },
      onMenuStateChange: (isOpen) {
        onOpen(isOpen);
      },
      customButton: Icon(
        menu.isOpen
            ? Icons.arrow_drop_up_rounded
            : Icons.arrow_drop_down_rounded,

        color: const Color(0xFF813511),
        size: 45.w,
      ),
      items:
          menu.listElements.map((item) {
            return DropdownMenuItem(
              value: item,
              child: SizedBox(
                width: 355.w,
                height: 50.h,
                child: Center(
                  child: Text(
                    item,
                    style: TextStyle(color: Colors.black, fontSize: 16.sp),
                  ),
                ),
              ),
            );
          }).toList(),
      dropdownStyleData: DropdownStyleData(
        width: 361.w,
        maxHeight: 300.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: Colors.white,
        ),
        offset: Offset(-290.w, 0),
      ),
      menuItemStyleData: MenuItemStyleData(
        customHeights: List.filled(menu.listElements.length, 50.h),
        padding: EdgeInsets.only(top: 5.h, left: 10.w, right: 10.w),
      ),
    ),
  );
}

class MenuElem {
  bool isOpen;
  String selectedElem;
  List<String> listElements;

  MenuElem({
    required this.isOpen,
    required this.selectedElem,
    required this.listElements,
  });
}
