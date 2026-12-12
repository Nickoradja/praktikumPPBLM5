import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/pengajuan_cubit.dart';
import '../model/layanan_model.dart';
import '../widgets/tombol_favorit.dart';

/// Rincian satu layanan dengan tombol Ajukan Permohonan.
class DetailLayananPage extends StatefulWidget {
  const DetailLayananPage({super.key, required this.namaLayanan});

  final String namaLayanan;

  @override
  State<DetailLayananPage> createState() => _DetailLayananPageState();
}

class _DetailLayananPageState extends State<DetailLayananPage> {
  // State lokal: hanya penting bagi halaman ini, jadi cukup setState().
  bool _sedangMengirim = false;

  Future<void> _ajukan(Layanan layanan) async {
    final cubit = context.read<PengajuanCubit>();

    if (cubit.state.sudahDiajukan(layanan.nama)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Layanan ini sudah diajukan dan masih diproses'),
        ),
      );
      return;
    }

    setState(() => _sedangMengirim = true);

    // Simulasi proses pengiriman permohonan.
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    cubit.ajukanLayanan(namaLayanan: layanan.nama, bidang: layanan.bidang);
    setState(() => _sedangMengirim = false);

    // Nilai balik untuk halaman sebelumnya.
    Navigator.pop(context, 'Permohonan ${layanan.nama} berhasil diajukan');
  }

  @override
  Widget build(BuildContext context) {
    final layanan = DataLayanan.cari(widget.namaLayanan);

    if (layanan == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Rincian Layanan')),
        body: const Center(child: Text('Layanan tidak ditemukan.')),
      );
    }

    final tema = Theme.of(context);

    return PopScope(
      // Mencegah kembali saat permohonan sedang dikirim.
      canPop: !_sedangMengirim,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Rincian Layanan'),
          actions: [TombolFavorit(namaLayanan: layanan.nama)],
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  children: [
                    CircleAvatar(radius: 28, child: Icon(layanan.ikon)),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(layanan.nama, style: tema.textTheme.titleLarge),
                          const SizedBox(height: 4),
                          Chip(label: Text(layanan.bidang)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(layanan.deskripsi),
                const SizedBox(height: 16),
                Text('Persyaratan', style: tema.textTheme.titleMedium),
                const SizedBox(height: 4),
                for (final syarat in layanan.persyaratan)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.check_circle_outline),
                    title: Text(syarat),
                  ),
                const SizedBox(height: 8),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.schedule),
                  title: const Text('Estimasi penyelesaian'),
                  subtitle: Text(layanan.estimasi),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: _sedangMengirim ? null : () => _ajukan(layanan),
              child: _sedangMengirim
                  ? const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 12),
                        Text('Mengirim...'),
                      ],
                    )
                  : const Text('Ajukan Permohonan'),
            ),
          ),
        ),
      ),
    );
  }
}
