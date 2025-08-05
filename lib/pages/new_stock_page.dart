import 'package:flutter/material.dart';

import 'dart:developer';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:tea/hive/model/inventory_model.dart';
import 'package:tea/my_text_field.dart';
import 'package:tea/my_widgets.dart';
import 'package:tea/pages/new_ceremonies.dart';

import '../hive/hive_boxes.dart';

class NewStockPage extends StatefulWidget {
  const NewStockPage({super.key});

  @override
  State<NewStockPage> createState() => _NewStockPageState();
}

class _NewStockPageState extends State<NewStockPage> {
  String previousText = '';

  TextEditingController dateController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  FocusNode quantityNode = FocusNode();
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
            actions: [KeyboardActionsItem(focusNode: quantityNode)],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  AppBarWidget(
                    body: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: SvgPicture.asset(
                            "assets/icons/arrow_back.svg",
                          ),
                        ),

                        MainTextWidget(title: "NEW STOCK"),
                        SizedBox(width: 20.w),
                      ],
                    ),
                  ),
                  SizedBox(height: 53.h),
                  MyTextField.textFieldForm("Name", 338.w, nameController),
                  SizedBox(height: 20.h),
                  MyTextField.textFieldForm(
                    "Quantity",
                    338.w,
                    quantityController,
                    keyboard: TextInputType.number,
                    myNode: quantityNode,
                  ),
                  SizedBox(height: 20.h),
                  MyTextField.textFieldForm(
                    "Expiration date",
                    338.w,
                    dateController,
                    keyboard: TextInputType.datetime,
                    onChange: (p0) => _validateDate(p0, dateController),
                  ),
                ],
              ),

              Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.paddingOf(context).bottom,
                ),
                child: MainBtnWidget(
                  title: 'Save',
                  onTap: () {
                    if (nameController.text.isNotEmpty &&
                        quantityController.text.isNotEmpty &&
                        dateController.text.isNotEmpty) {
                      Hive.box<InventoryModel>(HiveBoxes.inventoryModel).add(
                        InventoryModel(
                          expirationDate: dateController.text,
                          name: nameController.text,
                          quantity: quantityController.text,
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

  void _validateDate(String text, TextEditingController controller) {
    String sanitizedText = text.replaceAll(RegExp(r'[^0-9]'), '');
    String formattedText = '';

    for (int i = 0; i < sanitizedText.length && i < 8; i++) {
      formattedText += sanitizedText[i];
      if (i == 1 || i == 3) {
        formattedText += '/';
      }
    }

    List<String> parts = formattedText.split('/');
    if (parts.isNotEmpty && parts[0].isNotEmpty) {
      int? day = int.tryParse(parts[0]);
      if (day != null && day > 31) {
        formattedText = formattedText.substring(0, 2);
      }
    }
    if (parts.length > 1 && parts[1].isNotEmpty) {
      int? month = int.tryParse(parts[1]);
      if (month != null && month > 12) {
        formattedText = formattedText.substring(0, 2);
      }
    }

    controller.value = TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
    previousText = controller.text;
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
