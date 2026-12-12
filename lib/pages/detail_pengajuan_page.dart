import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/pengajuan_cubit.dart';

class DetailPengajuanPage extends StatelessWidget {
  const DetailPengajuanPage({super.key, required this.idPengajuan});

  final String idPengajuan;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rincian Pengajuan')),
      body: BlocBuilder<PengajuanCubit, PengajuanState>(
        builder: (context, state) {
          final pengajuan = state.cari(idPengajuan);
          if (pengajuan == null) {
            return const Center(child: Text('Pengajuan tidak ditemukan.'));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (pengajuan.dariLayanan) ...[
                _baris(Icons.assignment, 'Layanan', pengajuan.judul),
                _baris(Icons.category, 'Bidang Layanan', pengajuan.bidang),
              ] else ...[
                _baris(Icons.person, 'Nama', pengajuan.nama),
                _baris(Icons.email, 'Email', pengajuan.email),
                _baris(Icons.category, 'Bidang Layanan', pengajuan.bidang),
                _baris(Icons.schedule, 'Sesi Kunjungan', pengajuan.sesi),
              ],
              _baris(Icons.access_time, 'Waktu Pengajuan',
                  pengajuan.waktuFormat),
              _baris(
                pengajuan.selesai ? Icons.check_circle : Icons.hourglass_top,
                'Status',
                pengajuan.selesai
                    ? 'Selesai ditindaklanjuti'
                    : 'Sedang diproses',
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _baris(IconData ikon, String judul, String isi) {
    return Card(
      child: ListTile(
        leading: Icon(ikon),
        title: Text(judul),
        subtitle: Text(isi),
      ),
    );
  }
}
