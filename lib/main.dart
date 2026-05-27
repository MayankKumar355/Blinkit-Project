import 'package:dowld/contant/bottomNavigationBar.dart';
import 'package:dowld/cubit/cubitState/aiAgentCubit.dart';
import 'package:dowld/cubit/cubitState/otpCubit.dart';
import 'package:dowld/cubit/cubitState/themeCubit.dart';
import 'package:dowld/features/blinkitLoginScreen.dart';
import 'package:dowld/features/widgets/signUpScreen.dart';
import 'package:dowld/helper/authWrapper.dart';
import 'package:dowld/repository/aiAgentRepository.dart';
import 'package:dowld/repository/categoryRepository.dart';
import 'package:dowld/repository/groceryRepository.dart';
import 'package:dowld/repository/homeRepository.dart';
import 'package:dowld/repository/otpVerifyRepo.dart';
import 'package:dowld/repository/printRepository.dart';
import 'package:dowld/repository/productRepositry.dart';
import 'package:dowld/repository/searchRepositry.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb; // kIsWeb check ke liye zaroori import

import 'cubit/cubitState/categoryCubit.dart';
import 'cubit/cubitState/groceryCubit.dart';
import 'cubit/cubitState/homeCubit.dart';
import 'cubit/cubitState/printCubit.dart';
import 'cubit/cubitState/productCubit.dart';
import 'cubit/cubitState/searchCubit.dart';
import 'features/blinkitAccountScreen.dart';
import 'features/blinkitHomeScreen.dart';
import 'features/widgets/splashScreen.dart';

late SharedPreferences prefs;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyAH3ZNRsh8GDW8oq9tnOcy8OLPYH44C_58",
        authDomain: "blinkit-e0af7.firebaseapp.com",
        projectId: "blinkit-e0af7",
        storageBucket: "blinkit-e0af7.firebasestorage.app",
        messagingSenderId: "650731162416",
        appId: "1:650731162416:web:17632dd748cedeb16156f5",
          measurementId: "G-B9W4CKKZ1D"
      ),
    );
  } else {
    await Firebase.initializeApp();
  }

  prefs = await SharedPreferences.getInstance();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HeaderCubit(
            homeRepository: HomeRepository(),
            searchRepository: SearchRepository(),
            categoryRepository: CategoryRepository(),
            printRepository: PrintRepository(),
          )..loadHeader(),
        ),
        BlocProvider(create: (context) => SearchCubit(SearchRepository())),
        BlocProvider(create: (context) => CategoryCubit(repository: CategoryRepository())..fetchHomeCategories()),
        BlocProvider(create: (context) => ProductCubit(ProductRepository())..getProducts()),
        BlocProvider(create: (context) => GroceryCubit(GroceryRepository())..getGrocery()),
        BlocProvider(create: (context) => PrintCubit(PrintRepository())),
        BlocProvider(create: (context) => OtpCubit(OtpRepository())),
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(create: (context) => AiAgentCubit(AiAgentRepository())),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Blinkit Clone',
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            themeMode: themeMode,
            home: SplashScreen()
          );
        },
      ),
    );
  }
}