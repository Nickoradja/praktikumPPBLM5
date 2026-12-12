import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/favorit_cubit.dart';
import 'cubit/pengajuan_cubit.dart';
import 'navigation/app_routes.dart';

void main() {
  runApp(
    // Kedua Cubit disediakan di akar aplikasi, DI ATAS MaterialApp, sehingga
    // seluruh route (layar sempit, layar lebar, dan halaman yang dibuka lewat
    // named route) dapat menemukannya.
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => FavoritCubit()),
        BlocProvider(create: (context) => PengajuanCubit()),
      ],
      child: const NusantaraCerdasMobileApp(),
    ),
  );
}

class NusantaraCerdasMobileApp extends StatelessWidget {
  const NusantaraCerdasMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nusantara Cerdas Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      initialRoute: AppRoutes.beranda,
      routes: AppRoutes.daftarRoute(),
      onGenerateRoute: AppRoutes.bentukRoute,
      onUnknownRoute: AppRoutes.routeTidakDikenal,
    );
  }
}
