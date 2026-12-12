import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/pengajuan_cubit.dart';
import '../pages/layanan_page.dart';
import '../pages/lokasi_kantor_page.dart';
import '../pages/statistik_layanan_page.dart';
import '../pages/tanya_petugas_page.dart';
import '../pages/warga_page.dart';

class _Tujuan {
  const _Tujuan({
    required this.judul,
    required this.label,
    required this.ikon,
    required this.ikonTerpilih,
    required this.halaman,
    this.denganBadge = false,
  });

  final String judul;
  final String label;
  final IconData ikon;
  final IconData ikonTerpilih;
  final Widget halaman;

  /// true jika ikon tujuan ini menampilkan badge jumlah pengajuan.
  final bool denganBadge;
}

class KerangkaNavigasi extends StatefulWidget {
  const KerangkaNavigasi({super.key});

  @override
  State<KerangkaNavigasi> createState() => _KerangkaNavigasiState();
}

class _KerangkaNavigasiState extends State<KerangkaNavigasi> {
  int _indeksTerpilih = 0;

  // Satu daftar menjadi sumber halaman sekaligus destinasi, sehingga jumlah
  // destinasi selalu sama dengan jumlah halaman (mencegah RangeError).
  static const List<_Tujuan> _tujuan = [
    _Tujuan(
      judul: 'Layanan',
      label: 'Layanan',
      ikon: Icons.assignment_outlined,
      ikonTerpilih: Icons.assignment,
      halaman: LayananPage(),
    ),
    _Tujuan(
      judul: 'Warga',
      label: 'Warga',
      ikon: Icons.people_outline,
      ikonTerpilih: Icons.people,
      halaman: WargaPage(),
      denganBadge: true,
    ),
    _Tujuan(
      judul: 'Tanya Petugas',
      label: 'Petugas',
      ikon: Icons.chat_outlined,
      ikonTerpilih: Icons.chat,
      halaman: TanyaPetugasPage(),
    ),
    _Tujuan(
      judul: 'Lokasi Kantor',
      label: 'Lokasi',
      ikon: Icons.map_outlined,
      ikonTerpilih: Icons.map,
      halaman: LokasiKantorPage(),
    ),
    _Tujuan(
      judul: 'Statistik Layanan',
      label: 'Statistik',
      ikon: Icons.bar_chart_outlined,
      ikonTerpilih: Icons.bar_chart,
      halaman: StatistikLayananPage(),
    ),
  ];

  void _pilihTujuan(int indeks) {
    setState(() => _indeksTerpilih = indeks);
  }

  // Ikon tujuan. Untuk tujuan Warga, BlocSelector hanya membangun ulang
  // badge ketika totalPengajuan berubah; NavigationBar/NavigationRail
  // di sekitarnya tidak ikut dibangun ulang.
  Widget _buatIkon(_Tujuan t, {required bool terpilih}) {
    final ikon = Icon(terpilih ? t.ikonTerpilih : t.ikon);
    if (!t.denganBadge) return ikon;

    return BlocSelector<PengajuanCubit, PengajuanState, int>(
      selector: (state) => state.totalPengajuan,
      builder: (context, total) {
        return Badge(
          isLabelVisible: total > 0,
          label: Text('$total'),
          child: ikon,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool layarLebar = MediaQuery.of(context).size.width >= 600;
    final tujuanAktif = _tujuan[_indeksTerpilih];

    return Scaffold(
      appBar: AppBar(title: Text(tujuanAktif.judul)),
      body: layarLebar ? _tataLetakLebar() : tujuanAktif.halaman,
      bottomNavigationBar: layarLebar ? null : _buatBilahBawah(),
    );
  }

  // Bilah navigasi bawah, dipakai hanya pada layar sempit.
  Widget _buatBilahBawah() {
    return NavigationBar(
      selectedIndex: _indeksTerpilih,
      onDestinationSelected: _pilihTujuan,
      destinations: _tujuan
          .map(
            (t) => NavigationDestination(
              icon: _buatIkon(t, terpilih: false),
              selectedIcon: _buatIkon(t, terpilih: true),
              label: t.label,
            ),
          )
          .toList(),
    );
  }

  // Layar lebar: rail di kiri, isi halaman di kanan.
  Widget _tataLetakLebar() {
    return Row(
      children: [
        NavigationRail(
          selectedIndex: _indeksTerpilih,
          onDestinationSelected: _pilihTujuan,
          extended: true,
          destinations: _tujuan
              .map(
                (t) => NavigationRailDestination(
                  icon: _buatIkon(t, terpilih: false),
                  selectedIcon: _buatIkon(t, terpilih: true),
                  label: Text(t.judul),
                ),
              )
              .toList(),
        ),
        const VerticalDivider(thickness: 1, width: 1),
        Expanded(child: _tujuan[_indeksTerpilih].halaman),
      ],
    );
  }
}
