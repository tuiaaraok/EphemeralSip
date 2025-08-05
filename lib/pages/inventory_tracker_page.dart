import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:tea/hive/model/inventory_model.dart';
import 'package:tea/my_text_field.dart';
import 'package:tea/my_widgets.dart';
import 'package:tea/pages/new_ceremonies.dart';
import 'package:tea/pages/new_stock_page.dart';

import '../hive/hive_boxes.dart';

class InventoryTrackerPage extends StatefulWidget {
  const InventoryTrackerPage({super.key});
  @override
  State<InventoryTrackerPage> createState() => _InventoryTrackerPageState();
}

class _InventoryTrackerPageState extends State<InventoryTrackerPage> {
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
                    MainTextWidget(title: "Inventory tracker", fontSize: 28.sp),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder:
                                (BuildContext context) => const NewStockPage(),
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
                    Hive.box<InventoryModel>(
                      HiveBoxes.inventoryModel,
                    ).listenable(),
                builder: (context, Box<InventoryModel> box, _) {
                  return Column(
                    children:
                        box.values.toList().asMap().entries.map((entry) {
                          final index = entry.key;
                          final toElement = entry.value;
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder:
                                      (BuildContext context) =>
                                          AddInventoryTrackerPage(
                                            inventoryModel: toElement,
                                            indexKey: index,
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
                              child: Column(
                                children: [
                                  MainTextWidget(
                                    title:
                                        '${toElement.name} (${toElement.quantity}g)',
                                    fontSize: 28.sp,
                                    textAlign: TextAlign.center,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  MainTextWidget(
                                    title: toElement.expirationDate,
                                    fontSize: 20.19.sp,
                                    textAlign: TextAlign.center,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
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

// ignore: must_be_immutable
class AddInventoryTrackerPage extends StatefulWidget {
  AddInventoryTrackerPage({
    super.key,
    required this.inventoryModel,
    required this.indexKey,
  });
  InventoryModel inventoryModel;
  int indexKey;
  @override
  State<AddInventoryTrackerPage> createState() =>
      _AddInventoryTrackerPageState();
}

class _AddInventoryTrackerPageState extends State<AddInventoryTrackerPage> {
  String previousText = '';

  TextEditingController dateController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  FocusNode quantityNode = FocusNode();

  @override
  void initState() {
    super.initState();
    dateController.text = widget.inventoryModel.expirationDate;
    quantityController.text = widget.inventoryModel.quantity;
  }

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
                        MainTextWidget(title: widget.inventoryModel.name),
                        SizedBox(width: 20.w),
                      ],
                    ),
                  ),
                  SizedBox(height: 53.h),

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
                    Hive.box<InventoryModel>(HiveBoxes.inventoryModel).putAt(
                      widget.indexKey,
                      InventoryModel(
                        expirationDate: dateController.text,
                        name: widget.inventoryModel.name,
                        quantity: quantityController.text,
                      ),
                    );
                    Navigator.pop(context);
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
