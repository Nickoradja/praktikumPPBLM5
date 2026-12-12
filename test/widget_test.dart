import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:modul5_nusantara_cerdas_mobile/cubit/favorit_cubit.dart';
import 'package:modul5_nusantara_cerdas_mobile/cubit/pengajuan_cubit.dart';
import 'package:modul5_nusantara_cerdas_mobile/main.dart';

Widget _aplikasiUji() {
  return MultiBlocProvider(
    providers: [
      BlocProvider(create: (context) => FavoritCubit()),
      BlocProvider(create: (context) => PengajuanCubit()),
    ],
    child: const NusantaraCerdasMobileApp(),
  );
}

void main() {
  group('FavoritCubit', () {
    test('tandai dan batalTandai meng-emit salinan Set baru', () {
      final cubit = FavoritCubit();
      cubit.tandai('Beasiswa Daerah');
      expect(cubit.state, {'Beasiswa Daerah'});
      cubit.batalTandai('Beasiswa Daerah');
      expect(cubit.state, isEmpty);
      cubit.close();
    });
  });

  group('PengajuanCubit', () {
    test('ajukanLayanan menambah totalPengajuan', () {
      final cubit = PengajuanCubit();
      expect(cubit.state.totalPengajuan, 0);
      cubit.ajukanLayanan(namaLayanan: 'Akta Kelahiran', bidang: 'Kependudukan');
      expect(cubit.state.totalPengajuan, 1);
      expect(cubit.state.sudahDiajukan('Akta Kelahiran'), isTrue);
      cubit.close();
    });
  });

  testWidgets('Layar sempit menampilkan katalog layanan dan NavigationBar',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_aplikasiUji());

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Pembuatan KTP Elektronik'), findsOneWidget);

    // Tandai favorit: ikon bintang kosong berubah menjadi bintang penuh.
    expect(find.byIcon(Icons.star), findsNothing);
    await tester.tap(find.byIcon(Icons.star_border).first);
    await tester.pump();
    expect(find.byIcon(Icons.star), findsOneWidget);
  });
}
