import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/favorit_cubit.dart';
import '../cubit/pengajuan_cubit.dart';
import '../model/layanan_model.dart';
import '../model/pengajuan_model.dart';
import '../navigation/app_routes.dart';
import '../widgets/tombol_favorit.dart';

class WargaPage extends StatelessWidget {
  const WargaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        // Memakai named route, bukan Navigator.push langsung ke kelas halaman.
        onPressed: () => Navigator.pushNamed(context, AppRoutes.rincianLayanan),
        icon: const Icon(Icons.add),
        label: const Text('Pengajuan Baru'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        children: const [
          _BagianFavorit(),
          SizedBox(height: 16),
          _BagianRiwayat(),
        ],
      ),
    );
  }
}

/// Bagian Layanan Favorit: daftar reaktif, tanpa memandang tab bidang asal.
class _BagianFavorit extends StatelessWidget {
  const _BagianFavorit();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritCubit, Set<String>>(
      builder: (context, favorit) {
        final nama = favorit.toList()..sort();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Layanan Favorit (${nama.length})',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (nama.isEmpty)
              const Text(
                'Belum ada layanan favorit.\n'
                'Tandai layanan dengan ikon bintang pada tujuan Layanan.',
              )
            else
              for (final namaLayanan in nama)
                _KartuFavorit(namaLayanan: namaLayanan),
          ],
        );
      },
    );
  }
}

class _KartuFavorit extends StatelessWidget {
  const _KartuFavorit({required this.namaLayanan});

  final String namaLayanan;

  @override
  Widget build(BuildContext context) {
    final layanan = DataLayanan.cari(namaLayanan);

    return Card(
      child: ListTile(
        leading: const Icon(Icons.star, color: Colors.amber),
        title: Text(namaLayanan),
        subtitle: Text(layanan?.bidang ?? '-'),
        trailing: TombolFavorit(namaLayanan: namaLayanan),
        onTap: layanan == null
            ? null
            : () => Navigator.pushNamed(
                  context,
                  AppRoutes.detailLayanan,
                  arguments: namaLayanan,
                ),
      ),
    );
  }
}

/// Bagian Riwayat Pengajuan.
class _BagianRiwayat extends StatelessWidget {
  const _BagianRiwayat();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PengajuanCubit, PengajuanState>(
      builder: (context, state) {
        final riwayat = state.daftar;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Riwayat Pengajuan (${state.jumlahSelesai} dari '
              '${state.totalPengajuan} selesai)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            if (riwayat.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'Belum ada pengajuan.\n'
                  'Tekan tombol "Pengajuan Baru" atau ajukan dari tujuan Layanan.',
                ),
              )
            else ...[
              const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'Ketuk kartu untuk rincian, tahan untuk menandai selesai.',
                ),
              ),
              for (final pengajuan in riwayat)
                _KartuRiwayat(pengajuan: pengajuan),
            ],
          ],
        );
      },
    );
  }
}

class _KartuRiwayat extends StatelessWidget {
  const _KartuRiwayat({required this.pengajuan});

  final Pengajuan pengajuan;

  @override
  Widget build(BuildContext context) {
    final selesai = pengajuan.selesai;
    final keterangan = pengajuan.dariLayanan
        ? '${pengajuan.bidang} • Permohonan layanan'
        : '${pengajuan.bidang} • Sesi ${pengajuan.sesi}';

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.detailPengajuan,
          arguments: pengajuan.id,
        );
      },
      onLongPress: () {
        final berubah =
            context.read<PengajuanCubit>().tandaiSelesai(pengajuan.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              berubah
                  ? 'Pengajuan ${pengajuan.judul} ditandai selesai ditindaklanjuti'
                  : 'Pengajuan ini sudah ditandai selesai',
            ),
          ),
        );
      },
      child: Card(
        child: ListTile(
          leading: Icon(
            selesai ? Icons.check_circle : Icons.hourglass_top,
            color: selesai ? Colors.green : Colors.orange,
          ),
          title: Text(pengajuan.judul),
          subtitle: Text('$keterangan\n${pengajuan.waktuFormat}'),
          isThreeLine: true,
          trailing: Text(
            selesai ? 'Selesai' : 'Diproses',
            style: TextStyle(
              color: selesai ? Colors.green : Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
