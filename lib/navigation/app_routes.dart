import 'package:flutter/material.dart';

import '../pages/detail_layanan_page.dart';
import '../pages/detail_pengajuan_page.dart';
import '../pages/rincian_layanan_page.dart';
import 'kerangka_navigasi.dart';

class AppRoutes {
  static const String beranda = '/';
  static const String rincianLayanan = '/rincian-layanan';
  static const String detailPengajuan = '/detail-pengajuan';
  static const String detailLayanan = '/detail-layanan';

  // Route tanpa argumen didaftarkan di sini.
  static Map<String, WidgetBuilder> daftarRoute() {
    return {
      beranda: (context) => const KerangkaNavigasi(),
      // Dibuka dari FloatingActionButton sebagai halaman tersendiri.
      rincianLayanan: (context) =>
          const RincianLayananPage(halamanTersendiri: true),
    };
  }

  // Route yang memerlukan argumen.
  static Route<dynamic>? bentukRoute(RouteSettings settings) {
    final argumen = settings.arguments;

    if (settings.name == detailPengajuan && argumen is String) {
      return MaterialPageRoute(
        settings: settings,
        builder: (context) => DetailPengajuanPage(idPengajuan: argumen),
      );
    }

    // Argumen: nama layanan. Halaman ini mengembalikan String lewat
    // Navigator.pop(context, nilai).
    if (settings.name == detailLayanan && argumen is String) {
      return MaterialPageRoute<String>(
        settings: settings,
        builder: (context) => DetailLayananPage(namaLayanan: argumen),
      );
    }
    return null;
  }

  // Dipakai ketika nama route tidak terdaftar.
  static Route<dynamic> routeTidakDikenal(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(title: const Text('Route Tidak Ditemukan')),
        body: Center(child: Text('Route ${settings.name} belum terdaftar.')),
      ),
    );
  }
}
