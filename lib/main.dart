import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tea/firebase_options.dart';
import 'package:tea/hive/hive_boxes.dart';
import 'package:tea/hive/model/ceremonie_model.dart';
import 'package:tea/hive/model/country_model.dart';
import 'package:tea/hive/model/inventory_model.dart';
import 'package:tea/hive/model/mug_model.dart';
import 'package:tea/hive/model/tea_recipe_model.dart';
import 'package:tea/hive/model/type_recipe_model.dart';

import 'package:tea/pages/menu_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter(); // Инициализация Hive
  await Hive.openBox("privacyLink");

  Hive.registerAdapter(CeremonieModelAdapter());
  Hive.registerAdapter(CountryModelAdapter());
  Hive.registerAdapter(InventoryModelAdapter());
  Hive.registerAdapter(MugModelAdapter());
  Hive.registerAdapter(TeaRecipeModelAdapter());
  Hive.registerAdapter(TypeRecipeModelAdapter());
  await Hive.openBox<CeremonieModel>(HiveBoxes.ceremonieModel);
  await Hive.openBox<CountryModel>(HiveBoxes.countryModel);
  await Hive.openBox<InventoryModel>(HiveBoxes.inventoryModel);
  await Hive.openBox<MugModel>(HiveBoxes.mugModel);
  await Hive.openBox<TeaRecipeModel>(HiveBoxes.teaRecipeModel);
  await Hive.openBox<TypeRecipeModel>(HiveBoxes.typeRecipeModel);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(402, 874),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        title: 'EphemeralSip',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          colorScheme: Theme.of(
            context,
          ).colorScheme.copyWith(outline: Colors.transparent),
        ),
        home: const MenuPage(),
      ),
    );
  }
}
