// import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:shoppe/core/routing/app_router.dart';

void main() async {
  // setupDependencies();
  // WidgetsFlutterBinding.ensureInitialized();
  // CacheHelper.init();
  //  final String? accessToken=await CacheHelper.getSecureData(key: CacheConstants.accessToken);
  //  log(accessToken??"null");
  runApp(const ShoppeApp());
}

class ShoppeApp extends StatelessWidget {
  const ShoppeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Cairo'),
      routerConfig: RouteGenerator.mainRoutingInOurApp,
    );
  }
}
